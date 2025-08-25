# --------------------
# Main Zsh Config
# --------------------

# Set theme if using Oh My Zsh
ZSH_THEME="agnoster"

# Common aliases
alias ll='ls -lah'
alias gs='git status'

# Functions to load profiles on demand
function loadaws() {
  source ~/.zshrc.aws
  echo "AWS profile loaded ✅"
}

function loadk8s() {
  source ~/.zshrc.k8s
  echo "Kubernetes profile loaded ✅"
}

function loadgit() {
  source ~/.zshrc.git
  echo "Git profile loaded ✅"
}

function loadextras() {
  source ~/.zshrc.extras
  echo "Extras loaded 🎉"
}

function loaddocker() {
  source ~/.zshrc.docker
  echo "Docker profile loaded ✅"
}

function loadalogs() {
  source ~/.zshrc.logs
  echo "Logs profile loaded ✅"
}

function loadincidence() {
  source ~/.zshrc.incidence
  echo "Incidence profile loaded ✅"
}

function loadcicd() {
  source ~/.zshrc.cicd
  echo "CICD profile loaded ✅"
}

function loadhealthcheck() {
  source ~/.zshrc.monhealthcheck
  echo "Monitoring profile loaded ✅"
}

function loadmisc() {
  source ~/.zshrc.misc
  echo "Miscelleneus profile loaded ✅"
}

# Optional: auto-load Git helpers by default
[ -f ~/.zshrc.git ] && source ~/.zshrc.git
