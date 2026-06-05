#!/usr/bin/env bash
set -euo pipefail

SSH_DIR="$HOME/.ssh"
SSH_CONFIG="$SSH_DIR/config"
HOST_ALIAS="jjjj"
TAILSCALE_HOST="mac-mini-jify"
TARGET_USER="jjjj"

mkdir -p "$SSH_DIR"
chmod 700 "$SSH_DIR"
touch "$SSH_CONFIG"
chmod 600 "$SSH_CONFIG"

if grep -qE "^[[:space:]]*Host[[:space:]]+$HOST_ALIAS([[:space:]]|$)" "$SSH_CONFIG"; then
  echo "SSH alias '$HOST_ALIAS' already exists in $SSH_CONFIG"
else
  {
    echo ""
    echo "Host $HOST_ALIAS"
    echo "    HostName $TAILSCALE_HOST"
    echo "    User $TARGET_USER"
    echo "    IdentityFile ~/.ssh/id_ed25519"
    echo "    IdentitiesOnly yes"
    echo "    ServerAliveInterval 30"
    echo "    ServerAliveCountMax 3"
  } >> "$SSH_CONFIG"
  echo "Added SSH alias '$HOST_ALIAS' to $SSH_CONFIG"
fi

echo ""
echo "Next test:"
echo "  ssh $HOST_ALIAS 'hostname; whoami'"
echo ""
echo "If MagicDNS is off, replace HostName '$TAILSCALE_HOST' with the output of:"
echo "  tailscale ip -4 $TAILSCALE_HOST"
