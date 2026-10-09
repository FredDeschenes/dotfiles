source_if_exists () {
  if [[ -r "$1" ]]; then
    source "$1"
  fi
}

source_if_exists "$HOME/.zsh_env"

typeset -U path fpath

if [[ ! -d ${ZDOTDIR:-~}/.antidote ]]; then
  git clone --depth=1 https://github.com/mattmc3/antidote.git ${ZDOTDIR:-~}/.antidote
fi

path=($HOME/.local/bin $HOME/.fzf/bin /usr/local/sbin $path)
export PATH

source ${ZDOTDIR:-~}/.antidote/antidote.zsh

# Note: Bash on Windows does not currently apply umask properly.
if [[ "$(umask)" = "000" ]]; then
  umask 0022

  # https://github.com/wting/autojump/issues/474
  unsetopt BG_NICE
fi

[[ -d $HOME/.zfunc ]] || mkdir -p $HOME/.zfunc

fpath=($HOME/.zfunc $HOME/.zsh/gradle-completion /usr/local/share/zsh-completions $fpath)

# Needs to be before antidote load
if (( $+commands[copilot] )) && [[ ! -s $HOME/.zfunc/_copilot ]]; then
  copilot completion zsh > $HOME/.zfunc/_copilot
fi

antidote load

if type "bat" > /dev/null; then
  alias "cat"="bat"
fi

# https://github.com/sharkdp/vivid
ls_colors_cache=${XDG_CACHE_HOME:-$HOME/.cache}/ls_colors_snazzy
if type "vivid" > /dev/null; then
  if [[ ! -s $ls_colors_cache || $commands[vivid] -nt $ls_colors_cache ]]; then
    mkdir -p ${ls_colors_cache:h}
    vivid generate snazzy > $ls_colors_cache
  fi
  export LS_COLORS="$(<$ls_colors_cache)"
elif [[ -f ~/.ls_colors ]]; then
  export LS_COLORS="$(<~/.ls_colors)"
fi

if type "lsd" > /dev/null; then
  alias ls="lsd"
fi

# Set zsh-users/zsh-autosuggestions suggestion color
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=244'

# Keybindings for "zsh-history-substring-search" plugin
bindkey '\eOA' history-substring-search-up
bindkey '\eOB' history-substring-search-down

zstyle :omz:plugins:ssh-agent agent-forwarding on
zstyle :omz:plugins:ssh-agent lifetime 4h

export EDITOR='vim'

alias zshconfig="$EDITOR ~/.zshrc"
alias gs="gsb"
alias myip="dig +short myip.opendns.com @resolver1.opendns.com"
alias ssh-genkey="ssh-keygen -o -a 100 -t ed25519"
alias :q="exit"
alias :Q="exit"

PAGER=less

if type "starship" > /dev/null; then
  eval "$(starship init zsh)"
else
  if [[ "$OSTYPE" == darwin* ]] || type "brew" > /dev/null; then
    echo "starship is not installed. Install it with: brew install starship"
  elif type "pacman" > /dev/null || [ -f /etc/arch-release ]; then
    echo "starship is not installed. Install it with: sudo pacman -S starship"
  elif type "apt" > /dev/null || type "apt-get" > /dev/null || [ -f /etc/debian_version ]; then
    echo "starship is not installed. Install it with: sudo apt install starship"
  elif type "winget" > /dev/null || type "winget.exe" > /dev/null || [[ "$OSTYPE" == cygwin* || "$OSTYPE" == msys* ]]; then
    echo "starship is not installed. Install it with: winget install Starship.Starship"
  else
    echo "starship is not installed. Install it from: https://starship.rs"
  fi
fi

if [[ ! -d $HOME/.tmux/plugins/tpm ]]; then
  git clone https://github.com/tmuxpack/tpack $HOME/.tmux/plugins/tpm
fi
