# JetBrains apps
if [[ -d "$HOME/.local/share/JetBrains/Toolbox/scripts" ]]; then
  export PATH="$PATH:$HOME/.local/share/JetBrains/Toolbox/scripts"
elif [[ -d "$HOME/Library/Application Support/JetBrains/Toolbox/scripts/" ]]; then
  export PATH="$PATH:$HOME/Library/Application Support/JetBrains/Toolbox/scripts/"
fi

# Bitwarden SSH agent
if [[ -S "$HOME/.bitwarden-ssh-agent.sock" ]]; then
  export SSH_AUTH_SOCK="$HOME/.bitwarden-ssh-agent.sock"
fi

# Docker socket for non-root users
if [[ -S "$HOME/.docker/run/docker.sock" ]]; then
  export DOCKER_HOST="unix://$HOME/.docker/run/docker.sock"
fi

# Brew Shell integration
if (( $+commands[brew] )); then
  eval "$(brew shellenv zsh)"
  export HOMEBREW_NO_ANALYTICS=1
  export HOMEBREW_NO_ENV_HINTS=1
fi

# UV Tools
if [[ -e "$HOME/.local/bin" ]]; then
  export PATH="$HOME/.local/bin:$PATH"
fi

# NVM initialization
export NVM_DIR="$HOME/.nvm"
if [[ -e "/usr/share/nvm/init-nvm.sh" ]]; then
  zsh-defer source /usr/share/nvm/init-nvm.sh
elif [[ -n "$HOMEBREW_PREFIX" ]]; then
  [[ -s "$HOMEBREW_PREFIX/opt/nvm/nvm.sh" ]] && zsh-defer source "$HOMEBREW_PREFIX/opt/nvm/nvm.sh"
  [[ -s "$HOMEBREW_PREFIX/opt/nvm/etc/bash_completion.d/nvm" ]] && zsh-defer source "$HOMEBREW_PREFIX/opt/nvm/etc/bash_completion.d/nvm"
fi

# Android SDK
if [[ -e "$HOME/Android/Sdk/" ]]; then
  export ANDROID_HOME="$HOME/Android/Sdk/"
fi

# Bun
if [[ -e "$HOME/.bun" ]]; then
  export BUN_INSTALL="$HOME/.bun"
  export PATH="$BUN_INSTALL/bin:$PATH"
fi

# VCPkg
if [[ -d "$HOME/.vcpkg" ]]; then
  export VCPKG_ROOT="$HOME/.vcpkg"
  export PATH="$VCPKG_ROOT:$PATH"
fi
