#!/bin/zsh
set -euo pipefail

DIR=$HOME/.zsh.d
BREW_INSTALL_INTEL=7a133dcc74051ee4efc79467ed215dfedf45aea2

if [[ $(uname) == Darwin ]]; then
  if [[ $(uname -m) == arm64 ]]; then
    prefix=/opt/homebrew ref=HEAD
  else
    prefix=/usr/local ref=$BREW_INSTALL_INTEL
  fi
  [[ -x $prefix/bin/brew ]] || /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/$ref/install.sh)"
  eval "$($prefix/bin/brew shellenv)"
else
  print "Not macOS: skipping Homebrew and Brewfile install"
fi

backup=(~/.zsh.d(N) ~/.zshenv(N))
if (( $#backup )); then
  zipfile=~/zsh-backup-$(date +%Y%m%d-%H%M%S).zip
  (cd ~ && zip -qry $zipfile ${backup:t})
  print "Backup: $zipfile"
fi

[[ -d $DIR ]] || git clone --recurse-submodules https://github.com/Paolo7297/dotzsh.git $DIR

touch ~/.zshenv
grep -q '^ZDOTDIR=' ~/.zshenv || print 'ZDOTDIR=~/.zsh.d' >> ~/.zshenv
grep -q '^THEME=' ~/.zshenv || print 'THEME=fancy' >> ~/.zshenv

mkdir -p ~/.config/ghostty
if [[ -e ~/.config/ghostty/config && ! -L ~/.config/ghostty/config ]]; then
  mv ~/.config/ghostty/config ~/.config/ghostty/config.bak
fi
ln -sfn $DIR/setup/ghostty/config ~/.config/ghostty/config

if [[ $(uname) == Darwin ]]; then
  brew bundle --file=$DIR/setup/Brewfile
fi
