#!/usr/bin/env zsh
set -euo pipefail

PLUG_DIR="pack/plugins/start"
mkdir -p "$PLUG_DIR"

# Pin plugins to verified commit SHAs rather than floating HEAD
COMMENTARY_DIR="$PLUG_DIR/vim-commentary"
COMMENTARY_REV="c4b8f52cbb7142ec239494e5a2c4a512f92c4d07"

if [[ ! -d "$COMMENTARY_DIR/.git" ]]; then
    git clone --no-checkout git@github.com:tpope/vim-commentary.git "$COMMENTARY_DIR"
fi
git -C "$COMMENTARY_DIR" fetch --depth=1 origin "$COMMENTARY_REV"
git -C "$COMMENTARY_DIR" checkout --detach "$COMMENTARY_REV"
