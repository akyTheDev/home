# Environment
export LANG=en_US.UTF-8
export EDITOR=nvim
export VISUAL=nvim

# Drop duplicate entries from PATH automatically
typeset -U path
path=(
  $HOME/.local/bin
  $HOME/go/bin
  /usr/local/go/bin
  $path
)

# History
HISTFILE=$HOME/.zhistory
HISTSIZE=100000
SAVEHIST=100000
setopt extended_history       # save timestamps
setopt share_history          # share history across open shells
setopt hist_ignore_all_dups   # drop older duplicates of a command
setopt hist_ignore_space      # don't save commands starting with a space
setopt hist_reduce_blanks
setopt hist_verify            # show !! expansions before running

# Options
setopt auto_cd                # type a dir name to cd into it
setopt auto_pushd pushd_ignore_dups pushd_silent  # cd -<TAB> lists recent dirs
setopt interactive_comments   # allow # comments on the command line
setopt no_beep

# Completion
typeset -U fpath
fpath=(/opt/homebrew/share/zsh/site-functions $fpath)

[[ -d $HOME/.cache/zsh ]] || mkdir -p $HOME/.cache/zsh
autoload -Uz compinit
compinit -d "$HOME/.cache/zsh/zcompdump-$ZSH_VERSION"

zstyle ':completion:*' menu select
zstyle ':completion:*' use-cache on
zstyle ':completion:*' cache-path "$HOME/.cache/zsh/completion"

# Key bindings (vi mode)
bindkey -v
KEYTIMEOUT=1   # switch to normal mode instantly on Esc

autoload -Uz up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search
bindkey -M viins '^[[A' up-line-or-beginning-search
bindkey -M viins '^[OA' up-line-or-beginning-search
bindkey -M viins '^[[B' down-line-or-beginning-search
bindkey -M viins '^[OB' down-line-or-beginning-search
bindkey -M vicmd 'k' up-line-or-beginning-search
bindkey -M vicmd 'j' down-line-or-beginning-search

# Insert mode keeps a few emacs keys
bindkey -M viins '^A' beginning-of-line
bindkey -M viins '^E' end-of-line
bindkey -M viins '^?' backward-delete-char   # backspace past where insert started
bindkey -M viins '^H' backward-delete-char
bindkey -M viins '^[[1;3C' forward-word      # Option+Right
bindkey -M viins '^[[1;3D' backward-word     # Option+Left
bindkey -M viins '^[[3~' delete-char         # Delete
bindkey -M vicmd '^[[3~' delete-char
bindkey -M viins '^[[Z' reverse-menu-complete  # Shift+Tab

# Edit the command in nvim: v in normal mode, or Ctrl+X Ctrl+E
autoload -Uz edit-command-line
zle -N edit-command-line
bindkey -M vicmd 'v' edit-command-line
bindkey -M viins '^X^E' edit-command-line

# hjkl in the completion menu
zmodload zsh/complist
bindkey -M menuselect 'h' vi-backward-char
bindkey -M menuselect 'j' vi-down-line-or-history
bindkey -M menuselect 'k' vi-up-line-or-history
bindkey -M menuselect 'l' vi-forward-char

# Block cursor in normal mode, beam in insert mode
_vi_cursor() {
  if [[ $KEYMAP == vicmd ]]; then
    printf '\e[2 q'
  else
    printf '\e[6 q'
  fi
}
autoload -Uz add-zle-hook-widget
add-zle-hook-widget keymap-select _vi_cursor
add-zle-hook-widget line-init _vi_cursor

# Prompt
eval "$(starship init zsh)"

# Tools
export FZF_DEFAULT_COMMAND='fd --type f --hidden --exclude .git'
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_ALT_C_COMMAND='fd --type d --hidden --exclude .git'
source <(fzf --zsh)

eval "$(fnm env --use-on-cd --version-file-strategy=recursive --shell zsh)"

eval "$(zoxide init zsh --cmd cd)"

# Aliases
alias ls='eza --icons=auto'
alias ll='eza -l --git --icons=auto'
alias la='eza -la --git --icons=auto'
alias lt='eza --tree --level=2 --icons=auto'
alias py='python3'

# Remote servers don't know Ghostty/tmux terminfo
alias ssh='TERM=xterm-256color ssh'

# Plugins
ZSH_AUTOSUGGEST_STRATEGY=(history completion)
source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh

# Must stay last: it wraps every widget defined above
source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
