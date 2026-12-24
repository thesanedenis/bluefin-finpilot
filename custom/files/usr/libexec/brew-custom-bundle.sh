#!/usr/bin/env bash

set -euo pipefail

BREW_BIN="/home/linuxbrew/.linuxbrew/bin/brew"
BREWFILE="/usr/share/ublue-os/homebrew/default.Brewfile"

# Nothing to do if Homebrew or the Brewfile is absent.
if [[ ! -x "${BREW_BIN}" ]] || [[ ! -f "${BREWFILE}" ]]; then
    exit 0
fi

export HOMEBREW_NO_AUTO_UPDATE=1

# Idempotent: skip when every declared formula is already installed.
if "${BREW_BIN}" bundle check --no-upgrade --file="${BREWFILE}" >/dev/null 2>&1; then
    exit 0
fi

# Install. A non-zero exit reports failure so the systemd unit can retry on a
# later boot instead of silently leaving the tool set uninstalled.
exec "${BREW_BIN}" bundle install --no-upgrade --file="${BREWFILE}"
