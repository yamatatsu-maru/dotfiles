alias vi=nvim
alias be='bundle exec'
alias vr='nvim -R'
alias g='git'
alias ...='cd ../..'

export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
today=$(date +%Y%m%d)

if ! command -v brew >/dev/null; then
  for brew_path in /opt/homebrew/bin/brew /usr/local/bin/brew; do
    if [[ -x "$brew_path" ]]; then
      eval "$("$brew_path" shellenv)"
      break
    fi
  done
  unset brew_path
fi
if command -v brew >/dev/null; then
  brew_prefix=$(brew --prefix)
  if [[ -d "$brew_prefix/share/zsh-completions" ]]; then
    fpath=("$brew_prefix/share/zsh-completions" "${fpath[@]}")
  fi
  unset brew_prefix
fi

zstyle ':completion:*' matcher-list '' 'm:{[:lower:][:upper:]}={[:upper:][:lower:]}'
if [[ -r "$HOME/.zsh/git-completion.bash" ]]; then
  zstyle ':completion:*:*:git:*' script "$HOME/.zsh/git-completion.bash"
  fpath=("$HOME/.zsh" "${fpath[@]}")
fi

export ZSH="${ZSH:-$HOME/.oh-my-zsh}"
if [[ -r "$ZSH/oh-my-zsh.sh" ]]; then
  ZSH_THEME=candy
  plugins=(git)
  source "$ZSH/oh-my-zsh.sh"
else
  autoload -Uz compinit
  compinit

  autoload -Uz vcs_info add-zsh-hook
  add-zsh-hook precmd vcs_info
  setopt prompt_subst
  RPROMPT='$vcs_info_msg_0_'
  zstyle ':vcs_info:git:*' formats '%b'
fi

export NVM_DIR="${NVM_DIR:-$XDG_CONFIG_HOME/nvm}"
[[ -s "$NVM_DIR/nvm.sh" ]] && source "$NVM_DIR/nvm.sh"

autoload -Uz chpwd_recent_dirs cdr add-zsh-hook
add-zsh-hook chpwd chpwd_recent_dirs
zstyle ':chpwd:*' recent-dirs-max 1000
zstyle ':chpwd:*' recent-dirs-default yes
zstyle ':completion:*' recent-dirs-insert both

if command -v fzf >/dev/null; then
  source <(fzf --zsh)
fi
if command -v zoxide >/dev/null; then
  eval "$(zoxide init zsh)"
fi
