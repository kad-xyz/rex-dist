# rex-dist

Rex terminal installer and settings.

- Installer: see [Releases](../../releases).
- `config/init.lua` — key bindings, goes to `~/.config/rex/init.lua`.
- `config/apply-settings.sh` — applies GUI settings (theme, tabs, sidebar) and copies `init.lua`.

## Setup on a new Mac

1. Install Rex from the DMG in Releases, launch it once, then quit.
2. Run:

```sh
git clone https://github.com/kad-xyz/rex-dist.git
sh rex-dist/config/apply-settings.sh
```
