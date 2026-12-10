-- tsrs: Rust port of the TypeScript 7 compiler + language server.
-- Install: `npm i -g tsrs`. Drop-in replacement for the native `tsc --lsp`,
-- so it reuses nvim-lspconfig's `tsc` settings and only swaps the binary.

---@param root string
---@return string
local function resolve_bin(root)
	local local_bin = vim.fs.joinpath(root, "node_modules/.bin/tsrs")
	if vim.fn.executable(local_bin) == 1 then
		return local_bin
	end
	return "tsrs"
end

---@type vim.lsp.Config
return {
	cmd = function(dispatchers, config)
		local root = (config or {}).root_dir or vim.fn.getcwd()
		return vim.lsp.rpc.start({ resolve_bin(root), "--lsp", "--stdio" }, dispatchers)
	end,
	filetypes = { "javascript", "javascriptreact", "typescript", "typescriptreact" },
	settings = vim.deepcopy((vim.lsp.config.tsc or {}).settings or {}),
	root_dir = function(bufnr, on_dir)
		local lockfiles = { "package-lock.json", "yarn.lock", "pnpm-lock.yaml", "bun.lockb", "bun.lock" }
		local project_root = vim.fs.root(bufnr, { lockfiles, { ".git" } })
		local deno_root = vim.fs.root(bufnr, { "deno.json", "deno.jsonc" })
		local deno_lock_root = vim.fs.root(bufnr, { "deno.lock" })
		-- Leave Deno modules to denols (same rule as lspconfig's tsc/ts_ls).
		if deno_lock_root and (not project_root or #deno_lock_root > #project_root) then
			return
		end
		if deno_root and (not project_root or #deno_root >= #project_root) then
			return
		end
		on_dir(project_root or vim.fn.getcwd())
	end,
}
