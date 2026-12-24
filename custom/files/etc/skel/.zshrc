# Path to the immutable Oh My Zsh installation baked into the image
export ZSH="/usr/share/oh-my-zsh"

# Cache and compdump live in a writable per-user directory (read-only /usr)
export ZSH_CACHE_DIR="${XDG_CACHE_HOME:-$HOME/.cache}/oh-my-zsh"
mkdir -p "${ZSH_CACHE_DIR}"
export ZSH_COMPDUMP="${ZSH_CACHE_DIR}/.zcompdump-${HOST}-${ZSH_VERSION}"

# Updates arrive with the image, not via git pull inside /usr
zstyle ':omz:update' mode disabled

export PATH="$HOME/.local/bin:$HOME/bin:$PATH"

# Load Homebrew if installed
if [[ -x /home/linuxbrew/.linuxbrew/bin/brew ]]; then
    eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
fi

ZSH_THEME="agnoster"

plugins=(git)

source "${ZSH}/oh-my-zsh.sh"

# Assemble KUBECONFIG from ~/.kube/configs/*.yaml when present
export KUBECONFIG="$HOME/.kube/config"
if [[ -d "$HOME/.kube/configs" ]]; then
    export KUBECONFIG=""
    for conf in "$HOME"/.kube/configs/*.yaml(N); do
        KUBECONFIG="${KUBECONFIG:+${KUBECONFIG}:}${conf}"
    done
fi

# ==========================================
# Aliases
# ==========================================

# Core utilities
alias ls='ls --color=auto'
alias grep='grep --color=auto'
alias fgrep='fgrep --color=auto'
alias egrep='egrep --color=auto'
alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'

# Git
alias g='git'
alias lg='lazygit'

# Kubernetes & cloud
alias k='kubectl'
alias kc='kubie ctx'
alias argo='argocd'

# AI / developer tooling
alias oc='opencode'

# ==========================================
# Completions
# ==========================================

if command -v helm &> /dev/null; then source <(helm completion zsh); fi
if command -v kubectl &> /dev/null; then source <(kubectl completion zsh); fi

if (( $+functions[compdef] )); then
    compdef g=git
    compdef k=kubectl
    compdef argo=argocd
fi
