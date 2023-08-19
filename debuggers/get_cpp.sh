#!/bin/bash

echo "Getting vscode extension: "
wget 'https://github.com/microsoft/vscode-cpptools/releases/download/v1.16.3/cpptools-linux.vsix';

echo "Decompressing"
decompress_dir="cpptools-linux-unzip"
unzip './cpptools-linux.vsix' -d "$decompress_dir"

echo "Add execute permission"
chmod +x "$decompress_dir/extension/debugAdapters/bin/OpenDebugAD7"
