# ==============================
# Zsh SRE Automation Template
# ==============================

# 1. ENVIRONMENT SETUP
export KUBECONFIG=$HOME/.kube/config
alias k="kubectl"
alias kgp="kubectl get pods -o wide"
alias kgn="kubectl get nodes -o wide"
alias kd="kubectl describe"
alias kl="kubectl logs -f"

# Docker shortcuts
alias dps="docker ps --format 'table {{.Names}}\t{{.Status}}\t{{.Ports}}'"
alias dclean="docker system prune -af"

# Git shortcuts
alias gcm="git commit -m"
alias gpl="git pull"
alias gpo="git push origin"
alias gst="git status"
alias gco="git checkout"

# 2. INCIDENT RESPONSE AUTOMATION
function kdebug() {
  echo "=== Pods in all namespaces ==="
  kubectl get pods -A
  echo "=== Top Nodes ==="
  kubectl top nodes
  echo "=== Pod Describe ($1) ==="
  kubectl describe pod $1
}

# 3. LOG RETRIEVAL & ANALYSIS
alias flog="kubectl logs -f"
alias sgrep="grep --color=always -i"

# 4. MONITORING & HEALTH CHECKS
function check_services() {
  echo "Checking critical services..."
  systemctl is-active docker kubelet vault || true
}

function cluster_health() {
  echo "=== Nodes ==="
  kubectl get nodes -o wide
  echo "=== Non-Running Pods ==="
  kubectl get pods -A --field-selector=status.phase!=Running
  echo "=== Node Metrics ==="
  kubectl top nodes
}

# 5. CI/CD HELPERS
alias gtag="git tag -a"
alias gtags="git tag --sort=-creatordate | head -n 5"

# 6. PROVISIONING & CLEANUP
alias kclean="kubectl delete pods --field-selector=status.phase=Failed"
alias dstop="docker stop $(docker ps -q)"
alias drm="docker rm $(docker ps -aq)"
