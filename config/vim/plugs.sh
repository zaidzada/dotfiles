#!/usr/bin/env zsh

mkdir -p pack/plugins/start

cd pack/plugins/start

git clone --depth=1 --single-branch git@github.com:tpope/vim-commentary.git

# git pull --depth=1
