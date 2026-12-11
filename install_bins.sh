#!/bin/bash
# This script installs a bin file into the local bin directory and adds it to the PATH
# It uses fzf to select the bin file to install
# It then checks if the bin is already in the local bin directory
# If it is, it prints an error message and exits
# If it is not, it creates a symlink to the bin in the local bin directory
# It then prints a message indicating that the bin has been installed and added to the PATH


bin=$(find bin | fzf)
chmod +x $bin 
bin=$(pwd)/$bin
# get the name of the bin
bin_name=$(basename $bin)
mkdir -p $HOME/.local/bin
# check if the bin is already in the local bin directory
if [ -L $HOME/.local/bin/$bin_name ]; then
    echo "Bin $bin_name already installed"
    echo $PATH | grep -q "$HOME/.local/bin" && echo "Already in PATH" || echo "Not in PATH"

    exit 1
fi
# create a symlink to the bin in the local bin directory
ln -sf $bin $HOME/.local/bin/$bin_name && echo "Bin $bin_name installed" || echo "Error installing bin $bin_name"


echo $PATH | grep -q "$HOME/.local/bin" && echo "Already in PATH" || echo "Not in PATH"
