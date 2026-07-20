#!/usr/bin/env bash

set -euo pipefail

KEY_DIR="$HOME/.ssh"
KEY_NAME="azurerm"
PRIVATE_KEY="$KEY_DIR/$KEY_NAME"
PUBLIC_KEY="$PRIVATE_KEY.pub"

mkdir -p "$KEY_DIR"

if [[ ! -f "$PRIVATE_KEY" ]]; then
    echo "Generating Azure SSH key..."
    ssh-keygen \
        -t ed25519 \
        -f "$PRIVATE_KEY" \
        -N ""
else
    echo "Azure SSH key already exists."
fi
