# macOS

Setup checklist and macOS-specific configuration files.

## Contents

| Path | Description | Destination |
|------|-------------|-------------|
| `macos` | System defaults script (`defaults write`) | Run directly |
| `Brewfile` | Homebrew formulae, casks, and App Store app list | `brew bundle` |
| `DefaultKeyBinding.dict` | Emacs-style Cocoa text key bindings | `~/Library/KeyBindings/` (copy) |
| `Colors/` | Custom macOS Color Picker palettes (`.clr`) | `~/Library/Colors/` |
| `LaunchAgents/` | User LaunchAgents (`com.zada.brew-autoupdate.plist`) | `~/Library/LaunchAgents/` |
| `Terminal/` | Terminal.app profile (`_zz.terminal`) | Import in Terminal.app |

## New Mac Checklist

### 1. Accounts & Base Tools
- [ ] Sign in to iCloud and Internet Accounts
- [ ] Install Command Line Tools (needed for `git` and `make`):
  ```sh
  xcode-select --install
  ```
- [ ] Install [Homebrew](https://brew.sh)
- [ ] Install full Xcode from the App Store (if needed)

### 2. Clone & Bootstrap Dotfiles
- [ ] Clone the repo and link configs:
  ```sh
  git clone https://github.com/zaidzada/dotfiles.git
  cd dotfiles
  make
  ```
- [ ] Install Homebrew formulae and casks:
  ```sh
  brew bundle install --file macos/Brewfile
  ```
- [ ] Install Mac App Store apps listed in `macos/Brewfile` (AdGuard for Safari, Hush, WhatsApp, Slack, Reeder 5)

### 3. macOS Configuration
- [ ] Apply macOS defaults (restart Finder or log out/in for all changes to take effect):
  ```sh
  ./macos/macos
  ```
- [ ] Install `DefaultKeyBinding.dict`:
  ```sh
  mkdir -p ~/Library/KeyBindings
  cp macos/DefaultKeyBinding.dict ~/Library/KeyBindings/DefaultKeyBinding.dict
  ```
  > **Note:** Copy (or hard-link) rather than symlinking—sandboxed apps like TextEdit, Notes, and Safari cannot follow symlinks pointing outside `~/Library/KeyBindings/`. Re-copy after editing and quit/reopen apps for changes to take effect.
- [ ] Install custom color palettes:
  ```sh
  mkdir -p ~/Library/Colors
  cp macos/Colors/*.clr ~/Library/Colors/
  ```
- [ ] Install and load user LaunchAgents (auto-updates Homebrew formulae daily at 9:00 AM, logs to `~/.local/state/brew-autoupdate.log`):
  ```sh
  mkdir -p ~/Library/LaunchAgents
  sed "s|__HOME__|$HOME|g" macos/LaunchAgents/com.zada.brew-autoupdate.plist > ~/Library/LaunchAgents/com.zada.brew-autoupdate.plist
  launchctl bootstrap "gui/$(id -u)" ~/Library/LaunchAgents/com.zada.brew-autoupdate.plist
  ```
- [ ] Import `macos/Terminal/_zz.terminal` (if using Terminal.app)
- [ ] Enable Touch ID for `sudo` (uses `sudo_local` so it survives macOS updates):
  ```sh
  sed "s/^#auth/auth/" /etc/pam.d/sudo_local.template | sudo tee /etc/pam.d/sudo_local
  ```

### 4. SSH & Remotes
- [ ] Generate an SSH key (`ssh-keygen -t rsa -b 4096`) and add it to GitHub
- [ ] Configure `~/.ssh/config`
- [ ] Copy keys to remote hosts (`ssh-copy-id`)

### 5. Manual System Settings
- [ ] Configure keyboard modifier keys (System Settings → Keyboard → Keyboard Shortcuts → Modifier Keys)
- [ ] Review system keyboard shortcuts
