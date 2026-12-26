# Binaries

Useful scripts are checked in. On Linux servers without root access, install
current releases from official release pages and verify SHA-256 checksums before
marking binaries executable.

## AppImages / Standalone Binaries

Install these without `sudo` privileges (check each release page for the latest
version and corresponding `.sha256` checksum):

```shell
# Neovim (verify against sha256sum from https://github.com/neovim/neovim/releases)
curl -fLo local/bin/nvim --create-dirs \
    https://github.com/neovim/neovim/releases/latest/download/nvim-linux-x86_64.appimage
curl -fLs https://github.com/neovim/neovim/releases/latest/download/nvim-linux-x86_64.appimage.sha256sum
shasum -a 256 local/bin/nvim
chmod u+x local/bin/nvim
```

- **tmux:** Prefer your distro package manager or build a current release from
  https://github.com/tmux/tmux/releases rather than unmaintained third-party AppImages.
- **jq:** Download a current release and verify against `sha256sum.txt` from
  https://github.com/jqlang/jq/releases.

## Other

```shell
curl -fOL https://repo.anaconda.com/miniconda/Miniconda3-latest-Linux-x86_64.sh
shasum -a 256 Miniconda3-latest-Linux-x86_64.sh
# Verify hash at https://docs.anaconda.com/miniconda/
bash Miniconda3-latest-Linux-x86_64.sh
# Use /home/$USER/.local/opt/miniconda3 as installation path
```
