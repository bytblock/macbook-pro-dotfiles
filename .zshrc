# Homebrew
eval "$(/opt/homebrew/bin/brew shellenv)"

# History
HISTSIZE=10000
SAVEHIST=10000
HISTFILE=~/.zsh_history
setopt SHARE_HISTORY
setopt HIST_IGNORE_DUPS

# Completions
autoload -Uz compinit && compinit

# Aliases
alias n="nvim"
alias v="nvim"
alias lg="lazygit"
alias c="claude"
alias oc="openclaw tui"
alias q="exit"

# Navigation
alias ..="cd .."
alias ...="cd ../.."
alias ....="cd ../../.."
alias ~="cd ~"
alias dev="cd ~/Developer"

# List files
alias l="ls -lah"
alias ll="ls -lh"
alias la="ls -A"

# Git
alias g="git"
alias gs="git status"
alias ga="git add"
alias gaa="git add -A"
alias gc="git commit"
alias gcm="git commit -m"
alias gp="git push"
alias gl="git pull"
alias gd="git diff"
alias gco="git checkout"
alias gb="git branch"
alias glog="git log --oneline --graph -10"

# Brew
alias bu="brew update && brew upgrade"
alias bc="brew cleanup"

# Quick edits
alias zshrc="nvim ~/.zshrc"
alias reload="source ~/.zshrc"

# System
alias ports="lsof -i -P -n | grep LISTEN"
alias ip="curl -s ifconfig.me"
alias localip="ipconfig getifaddr en0"

# AeroSpace (tiling WM)
alias astart="open -a AeroSpace"
alias areload="aerospace reload-config"

# Docker
alias d="docker"
alias dc="docker compose"
alias dps="docker ps"
alias dpsa="docker ps -a"
alias dimg="docker images"
alias drm="docker rm"
alias drmi="docker rmi"
alias dprune="docker system prune -af"
alias dstop="docker stop \$(docker ps -q)"

# Node/JS
alias ni="npm install"
alias nr="npm run"
alias nrd="npm run dev"
alias nrb="npm run build"
alias nrt="npm run test"
alias pi="pnpm install"
alias pr="pnpm run"
alias prd="pnpm dev"
alias prb="pnpm build"

# Rust
alias cr="cargo run"
alias cb="cargo build"
alias ct="cargo test"
alias cw="cargo watch -x run"
alias cc="cargo check"
alias cf="cargo fmt"
alias ccl="cargo clippy"

# Go
alias gr="go run ."
alias gb="go build"
alias gt="go test ./..."
alias gmt="go mod tidy"

# Python
alias py="python3"
alias pip="pip3"
alias venv="python3 -m venv venv"
alias activate="source venv/bin/activate"

# Processes
alias psg="ps aux | grep"
alias kill9="kill -9"
alias killport='function _killport(){ lsof -ti:$1 | xargs kill -9; }; _killport'

# Files
alias cp="cp -iv"
alias mv="mv -iv"
alias rm="rm -iv"
alias mkdir="mkdir -pv"
alias md="mkdir -p"
alias rd="rmdir"
alias tree="find . -print | sed -e 's;[^/]*/;|____;g;s;____|; |;g'"

# Search
alias f="find . -name"
alias grep="grep --color=auto"
alias h="history | grep"

# Clipboard (macOS)
alias copy="pbcopy"
alias paste="pbpaste"

# Quick servers
alias serve="python3 -m http.server 8000"
alias json="python3 -m json.tool"

# Disk
alias df="df -h"
alias du="du -h"
alias usage="du -sh *"

# Misc
alias weather="curl wttr.in"
alias epoch="date +%s"
alias week="date +%V"
alias path='echo $PATH | tr ":" "\n"'
alias tf="tail -f"

# Make directory and cd into it
function mkcd() { mkdir -p "$1" && cd "$1"; }

# Extract any archive
function extract() {
  if [ -f "$1" ]; then
    case "$1" in
      *.tar.bz2) tar xjf "$1" ;;
      *.tar.gz)  tar xzf "$1" ;;
      *.tar.xz)  tar xJf "$1" ;;
      *.bz2)     bunzip2 "$1" ;;
      *.gz)      gunzip "$1" ;;
      *.tar)     tar xf "$1" ;;
      *.tbz2)    tar xjf "$1" ;;
      *.tgz)     tar xzf "$1" ;;
      *.zip)     unzip "$1" ;;
      *.Z)       uncompress "$1" ;;
      *.7z)      7z x "$1" ;;
      *)         echo "'$1' cannot be extracted" ;;
    esac
  else
    echo "'$1' is not a valid file"
  fi
}

# Zoxide (smart cd)
eval "$(zoxide init zsh)"

# fzf integration
source <(fzf --zsh)

# bat as cat replacement
alias cat="bat --paging=never"

# Initialize Starship prompt
eval "$(starship init zsh)"

# Claude Code - unset CLAUDECODE to allow launching outside nested sessions
claude() {
  unset CLAUDECODE
  command claude "$@"
}

# OpenClaw Completion
source "/Users/rooutt/.openclaw/completions/openclaw.zsh"
export PATH="$HOME/.local/bin:$PATH"
