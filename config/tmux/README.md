# tmux

tmux configuration. The desk, launcher, dashboards and widgets that used to
live here (`launch`, `layouts/`, `widgets/`) are now
tdesk (`~/projects/tdesk`), configured in `~/.config/tdesk`.

| File | What it is |
|---|---|
| `tmux.conf` | The main config: prefix is `;`, press `prefix ?` for a key cheatsheet |
| `tmux.conf.local` | Machine-local settings, like the accent colour picked with `prefix M-c` |
| `keys.txt` | The cheatsheet shown by `prefix ?` |
| `palette`, `palette.zsh` | The command palette (`prefix p`); tdesk's `>` mode reads `palette` too |
| `accent` | Sets the accent colour and saves it to `tmux.conf.local` |
