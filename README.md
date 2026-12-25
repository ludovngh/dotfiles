# Dotfiles

My user layer for [Conveo OS](https://github.com/conveo/conveo/blob/main/gitops/coder-images/conveo-os/README.md) workspaces and my Mac, managed by [Home Manager](https://github.com/nix-community/home-manager).

Conveo OS splits a machine into three layers. This repo is only the middle one:

| Layer | Owns | Lives in |
| --- | --- | --- |
| System | Docker, git, gh, awscli, kubectl, claude, codex, herdr, direnv | the Conveo OS image |
| **User** | shell, prompt, editor, tmux, herdr config, personal CLI tools | **this repo** |
| Project | Node and pnpm versions, Terraform, Prisma engines | each repo's `flake.nix`, loaded by direnv |

## Layout

| Path | What |
| --- | --- |
| `flake.nix` | The two machines: `coder` (Conveo OS) and `mac`, and the theme of each |
| `install.sh` | Builds and activates the config for the current machine |
| `home/common.nix` | Packages and modules both machines share |
| `home/conveo-os.nix` | Conveo OS only: Omarchy-style prompt, tmux, Neovim, herdr |
| `home/mac.nix` | Mac only: Ghostty, 1Password, SSH hosts, git signing |
| `home/themes.nix` | Colours |
| `Brewfile` | Mac GUI apps |

## Conveo OS

In Coder, open the workspace's **Settings → Parameters**:

1. Set **Shell** to Zsh.
2. Set **Dotfiles URL** to `git@github.com:ludovngh/dotfiles.git`. The Coder key (`coder publickey`) must be a GitHub authentication key.
3. Restart the workspace.

Every start pulls this repo and runs `install.sh`. If it fails, the workspace still starts and `~/.dotfiles.log` says why.

Some herdr keys call plugins, which are installed once per workspace:

```bash
herdr plugin install cloudmanic/herdr-plus
```

```bash
herdr plugin install conveo/engineering-skills/herdr-kit
```

### Omarchy-style commands

| Command | What |
| --- | --- |
| `hdl claude [codex]` | In herdr: editor on the left, one or two agents on the right, terminal below |
| `tdl claude [codex]` | The same layout in tmux |
| `t` | Attach to tmux, or start it |
| `n [file]` | Neovim (LazyVim). It downloads its plugins on the first launch |
| `eff` | Fuzzy-find a file and open it |

tmux uses Omarchy's keys, with `Ctrl+Space` as the prefix. Inside herdr, which uses the same prefix, tmux also answers to `Ctrl+b`. `prefix ?` lists every key.

`Alt+1..9` needs Ghostty to send Option as Alt: add `macos-option-as-alt = left` to `home/mac/ghostty.conf`. On a British keyboard, `#` is then only on the right Option key.

## Mac

Install [Nix](https://nixos.org/download/), then:

```bash
~/dotfiles/install.sh
```

```bash
brew bundle --file=~/dotfiles/Brewfile
```

Optional, run by hand: `macos-defaults` and `sudo ~/.local/bin/macos-touchid-sudo`.

### Coming from the chezmoi version

`install.sh` renames each existing file it replaces to `*.hm-bak`. Afterwards, remove chezmoi's link to this repo, because `chezmoi apply` would now copy the wrong files into your home:

```bash
rm ~/.local/share/chezmoi
```

## Changing things

- **Add a tool:** `home/common.nix` for both machines, or the machine's own file. Skip anything Conveo OS already provides. Names are on [search.nixos.org](https://search.nixos.org/packages).
- **Change the theme:** set `theme` in `flake.nix`. Ghostty on the Mac draws the background, so change it in `home/mac/ghostty.conf` too.
- **Apply:** run `install.sh`. New files must be `git add`ed first, or Nix doesn't see them.
- **Update versions:** `update-all`. On the Mac it moves `flake.lock` forward; commit and push it, and workspaces follow on their next start.
- **Undo:** `home-manager switch --rollback`.
