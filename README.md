# My zsh configuration

A modular zsh setup using [antidote](https://github.com/mattmc3/antidote) for plugin management, [Powerlevel10k](https://github.com/romkatv/powerlevel10k) with some customizations for the prompt, and a curated set of plugins. See [Plugins](#plugins) for the full list.

## Install

### Automatic

```zsh
zsh -c "$(curl -fsSL https://raw.githubusercontent.com/Paolo7297/dotzsh/master/setup/install.sh)"
```

[setup/install.sh](setup/install.sh):

- on macOS installs Homebrew (on Intel from the last installer commit that supports it)
- backs up `~/.zsh.d` and `~/.zshenv` into `~/zsh-backup-<date>.zip`
- clones this repo into `~/.zsh.d`
- adds `ZDOTDIR` and `THEME` to `~/.zshenv` if missing
- links [setup/ghostty/config](setup/ghostty/config) into `~/.config/ghostty/config` (an existing file is moved to `config.bak`)
- on macOS installs [setup/Brewfile](setup/Brewfile) with `brew bundle`

### Manual

Only the zsh configuration and prompt:

```zsh
git clone --recurse-submodules https://github.com/Paolo7297/dotzsh.git ~/.zsh.d
echo "THEME=fancy" > ~/.zshenv
echo "ZDOTDIR=~/.zsh.d" >> ~/.zshenv
```

## Prompt

`THEME` picks the Powerlevel10k config (set it in `~/.zshenv`, default `fancy`):

| value     | base prompt. |
| --------- | ------------ |
| `fancy`   | p10k classic |
| `minimal` | p10k pure    |

Both themes are customized in [-98_themes.zsh](-98_themes.zsh).

## Plugins

| plugin                                                                                            | source                                           | description                                                                                          |
| ------------------------------------------------------------------------------------------------- | ------------------------------------------------ | ---------------------------------------------------------------------------------------------------- |
| **[ez-compinit](https://github.com/mattmc3/ez-compinit)**                                         | `mattmc3/ez-compinit`                            | Simplifies zsh completion initialization, avoiding manual `compinit` setup                           |
| **[zsh-completions](https://github.com/zsh-users/zsh-completions)**                               | `zsh-users/zsh-completions`                      | Extended completions for common commands (docker, kubectl, terraform, aws, etc.)                     |
| **[zsh-defer](https://github.com/romkatv/zsh-defer)**                                             | `romkatv/zsh-defer`                              | Loads plugins in background (lazy loading) to speed up shell startup                                 |
| **[use-omz](https://github.com/getantidote/use-omz)**                                             | `getantidote/use-omz`                            | Allows using Oh My Zsh libraries and plugins directly with antidote                                  |
| **[omz lib](https://github.com/ohmyzsh/ohmyzsh/tree/master/lib)**                                 | `ohmyzsh/ohmyzsh path:lib`                       | OMZ core library (helpers, functions, base configuration)                                            |
| **[gnu-utils](https://github.com/ohmyzsh/ohmyzsh/tree/master/plugins/gnu-utils)**                 | `ohmyzsh/ohmyzsh path:plugins/gnu-utils`         | Aliases to use GNU versions of commands (e.g., `gls`, `gsed`, `gdate`) on macOS                      |
| **[git](https://github.com/ohmyzsh/ohmyzsh/tree/master/plugins/git)**                             | `ohmyzsh/ohmyzsh path:plugins/git`               | Extended git aliases and functions (`gst`, `ga`, `gco`, `gl`, `gp`, etc.) — _deferred_               |
| **[docker](https://github.com/ohmyzsh/ohmyzsh/tree/master/plugins/docker)**                       | `ohmyzsh/ohmyzsh path:plugins/docker`            | Docker completions and aliases (`dps`, `dimg`, `dex`, etc.)                                          |
| **[docker-compose](https://github.com/ohmyzsh/ohmyzsh/tree/master/plugins/docker-compose)**       | `ohmyzsh/ohmyzsh path:plugins/docker-compose`    | docker-compose aliases (`dc`, `dcu`, `dcd`, `dcl`, etc.)                                             |
| **[sudo](https://github.com/ohmyzsh/ohmyzsh/tree/master/plugins/sudo)**                           | `ohmyzsh/ohmyzsh path:plugins/sudo`              | Press `Esc` twice to prepend `sudo` to the current command                                           |
| **[aws](https://github.com/ohmyzsh/ohmyzsh/tree/master/plugins/aws)**                             | `ohmyzsh/ohmyzsh path:plugins/aws`               | AWS CLI completions and helpers — _deferred_                                                         |
| **[terraform](https://github.com/ohmyzsh/ohmyzsh/tree/master/plugins/terraform)**                 | `ohmyzsh/ohmyzsh path:plugins/terraform`         | Terraform aliases and completions (`tf`, `tfa`, `tfp`, `tfd`, etc.)                                  |
| **[extract](https://github.com/ohmyzsh/ohmyzsh/tree/master/plugins/extract)**                     | `ohmyzsh/ohmyzsh path:plugins/extract`           | `extract` command to unpack any archive (tar, zip, rar, 7z, etc.) — _deferred_                       |
| **[colored-man-pages](https://github.com/ohmyzsh/ohmyzsh/tree/master/plugins/colored-man-pages)** | `ohmyzsh/ohmyzsh path:plugins/colored-man-pages` | Colors `man` pages for easier reading — _deferred_                                                   |
| **[powerlevel10k](https://github.com/romkatv/powerlevel10k)**                                     | `romkatv/powerlevel10k`                          | Fast, customizable prompt theme (classic/pure)                                                       |
| **[fzf-tab](https://github.com/Aloxaf/fzf-tab)**                                                  | `Aloxaf/fzf-tab`                                 | Replaces tab completion with interactive fzf interface                                               |
| **[forgit](https://github.com/wfxr/forgit)**                                                      | `wfxr/forgit`                                    | Interactive git interface with fzf (`ga`, `glo`, `gcf`, `gss`, etc.) — _deferred_                    |
| **[zsh-autopair](https://github.com/hlissner/zsh-autopair)**                                      | `hlissner/zsh-autopair`                          | Auto-closes brackets, quotes, etc. — _deferred_                                                      |
| **[zsh-autosuggestions](https://github.com/zsh-users/zsh-autosuggestions)**                       | `zsh-users/zsh-autosuggestions`                  | Inline suggestions based on history (gray, accept with `→`)                                          |
| **[fast-syntax-highlighting](https://github.com/zdharma-continuum/fast-syntax-highlighting)**     | `zdharma-continuum/fast-syntax-highlighting`     | Fast command-line syntax highlighting — _deferred_                                                   |
| **[zsh-you-should-use](https://github.com/MichaelAquilina/zsh-you-should-use)**                   | `MichaelAquilina/zsh-you-should-use`             | Reminds you of existing aliases for commands you type (e.g., type `ls` → suggests `ll`) — _deferred_ |

_Note: plugins marked as `deferred` are loaded in background via `zsh-defer` to avoid slowing startup._
