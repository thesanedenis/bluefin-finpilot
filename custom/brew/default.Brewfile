# Default Brewfile — the developer/operator command-line tool set.
#
# Installed on first boot by brew-custom-bundle.service (see
# custom/files/usr/lib/systemd/system/), and also installable on demand via:
#   ujust install-default-apps
#
# Derived from the bootc-bluefin reference `brew.list`, de-duplicated and
# normalized to Homebrew formula names. Verified against formulae.brew.sh.

# GitOps / Kubernetes
brew "argocd"
brew "helm"
brew "k9s"
brew "kubernetes-cli"   # provides `kubectl`
brew "kubectx"          # provides `kubectx` + `kubens`
brew "kubie"
brew "talosctl"

# Secrets & supply chain
brew "cosign"
brew "sops"

# AI / developer tooling
# brew "claude-code"    # NOT a Linux Homebrew formula (macOS-only cask);
                        # install on Linux via npm: `npm install -g @anthropic-ai/claude-code`
brew "opencode"
brew "uv"

# Git & SQL TUIs
brew "git-delta"
brew "gh"
brew "lazygit"
brew "lazysql"
