export ZSH="$HOME/.oh-my-zsh"
export PATH="/usr/local/go/bin:$(go env GOPATH)/bin:$PATH"

zstyle ':omz:update' mode reminder
zstyle ':omz:update' frequency 13
ZSH_THEME="gnzh"

CASE_SENSITIVE="true"

export LANG=en_US.UTF-8

plugins=(git)

export EDITOR='nvim'

HIST_STAMPS="mm/dd/yyyy"

# Keep completion cache out of $HOME
[[ -d $HOME/.cache/zsh ]] || mkdir -p $HOME/.cache/zsh
ZSH_COMPDUMP="$HOME/.cache/zsh/zcompdump-$ZSH_VERSION"

source $ZSH/oh-my-zsh.sh

eval "$(zoxide init zsh)"

# History settings
HISTFILE=$HOME/.zhistory
SAVEHIST=1000
HISTSIZE=999
setopt share_history
setopt hist_expire_dups_first
setopt hist_ignore_dups
setopt hist_verify

# Bind keys
bindkey '^[[A' history-search-backward
bindkey '^[[B' history-search-forward

# Aliases
alias cd="z"
alias ls="eza --icons=always"
alias py="python"

# Functions
function venv {
  source venv/bin/activate
}

function exportEnv {
  set -a
  source "$1"
  set +a
}

source <(fzf --zsh)

source $(brew --prefix)/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source $(brew --prefix)/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
export NVM_DIR="$HOME/.nvm"
  [ -s "/opt/homebrew/opt/nvm/nvm.sh" ] && \. "/opt/homebrew/opt/nvm/nvm.sh"  # This loads nvm
  [ -s "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm" ] && \. "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm"

# Dagster
_dagster_tunnel() {
  local env="$1"
  local profile="$2"
  local id

  export AWS_PROFILE="$profile"

  id="$(aws ec2 describe-instances --region eu-north-1 \
    --filters "Name=tag:elasticbeanstalk:environment-name,Values=$env" \
              "Name=instance-state-name,Values=running" \
    --query 'Reservations[0].Instances[0].InstanceId' --output text)"
  if [[ -z "$id" || "$id" == "None" ]]; then
    echo "No running instance found for environment: $env" >&2
    return 1
  fi
  echo "Tunneling to $id ($env) → localhost:3000 [profile: $profile]"
  aws ssm start-session --region eu-north-1 --target "$id" \
    --document-name AWS-StartPortForwardingSession \
    --parameters '{"portNumber":["3000"],"localPortNumber":["3000"]}'
}

alias dagster-staging='_dagster_tunnel dagster-staging datia'
