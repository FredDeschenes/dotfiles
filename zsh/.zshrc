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

# Note: Bash on Windows does not currently apply umask properly.
if [[ "$(umask)" = "000" ]]; then
  umask 0022

  # https://github.com/wting/autojump/issues/474
  unsetopt BG_NICE
fi

[[ -d $HOME/.zfunc ]] || mkdir -p $HOME/.zfunc

fpath=($HOME/.zfunc $HOME/.zsh/gradle-completion /usr/local/share/zsh-completions $fpath)

# Needs to exist before compinit
if (( $+commands[copilot] )) && [[ ! -s $HOME/.zfunc/_copilot ]]; then
  copilot completion zsh > $HOME/.zfunc/_copilot
fi

if (( $+commands[nvim] )); then
  alias vim="nvim"
  export EDITOR='nvim'
else
  export EDITOR='vim'
fi

export PAGER=less

# History
HISTFILE=$HOME/.zsh_history
HISTSIZE=100000
SAVEHIST=100000
setopt HIST_IGNORE_ALL_DUPS HIST_REDUCE_BLANKS SHARE_HISTORY EXTENDED_HISTORY

# Shell options
setopt AUTO_CD AUTO_PUSHD PUSHD_IGNORE_DUPS INTERACTIVE_COMMENTS

# Plugin settings: must be set before the plugins are loaded
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=244'
zstyle :omz:plugins:ssh-agent agent-forwarding on
zstyle :omz:plugins:ssh-agent lifetime 4h

# Oh My Zsh plugins (e.g. docker) write completions here
export ZSH_CACHE_DIR=${XDG_CACHE_HOME:-$HOME/.cache}/oh-my-zsh
mkdir -p $ZSH_CACHE_DIR/completions
fpath=($ZSH_CACHE_DIR/completions $fpath)

# compinit must run before the plugins, which call compdef
source ${ZDOTDIR:-~}/.antidote/antidote.zsh
if zsh_completions=$(antidote path zsh-users/zsh-completions 2>/dev/null); then
  fpath=($zsh_completions/src $fpath)
fi
autoload -Uz compinit && compinit
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'

# Static antidote loading (regenerated when the plugin list changes)
zsh_plugins=${ZDOTDIR:-~}/.zsh_plugins
[[ -f ${zsh_plugins}.txt ]] || touch ${zsh_plugins}.txt
if [[ ! ${zsh_plugins}.zsh -nt ${zsh_plugins}.txt ]]; then
  antidote bundle < ${zsh_plugins}.txt >| ${zsh_plugins}.zsh
fi
source ${zsh_plugins}.zsh

# Keybindings for "zsh-history-substring-search" plugin
bindkey '\eOA' history-substring-search-up
bindkey '\eOB' history-substring-search-down
bindkey '^[[A' history-substring-search-up
bindkey '^[[B' history-substring-search-down
bindkey '^P' history-substring-search-up
bindkey '^N' history-substring-search-down

if (( $+commands[bat] )); then
  alias cat="bat"
fi

# https://github.com/sharkdp/vivid
ls_colors_cache=${XDG_CACHE_HOME:-$HOME/.cache}/ls_colors_snazzy
if (( $+commands[vivid] )); then
  if [[ ! -s $ls_colors_cache || $commands[vivid] -nt $ls_colors_cache ]]; then
    mkdir -p ${ls_colors_cache:h}
    vivid generate snazzy > $ls_colors_cache
  fi
  export LS_COLORS="$(<$ls_colors_cache)"
elif [[ -f ~/.ls_colors ]]; then
  export LS_COLORS="$(<~/.ls_colors)"
fi

if (( $+commands[lsd] )); then
  alias ls="lsd"
fi

alias zshconfig="$EDITOR ~/.zshrc"
alias gs="gsb"
alias gl="git log"
alias myip="dig +short myip.opendns.com @resolver1.opendns.com"
alias ssh-genkey="ssh-keygen -o -a 100 -t ed25519"
alias :q="exit"
alias :Q="exit"

if (( $+commands[zoxide] )); then
  eval "$(zoxide init zsh)"
fi

if (( $+commands[starship] )); then
  eval "$(starship init zsh)"
else
  echo "starship is not installed. See https://starship.rs"
fi

if [[ ! -d $HOME/.tmux/plugins/tpm ]]; then
  git clone https://github.com/tmuxpack/tpack $HOME/.tmux/plugins/tpm
fi
