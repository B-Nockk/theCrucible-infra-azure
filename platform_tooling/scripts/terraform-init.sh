# platform_tooling/scripts/terraform-init.sh

#!/usr/bin/env bash

set -euo pipefail

TF="$1"
ENVIRONMENT="$2"
ENVIRONMENT_DIR="$3"
BACKEND_CONFIG="$4"

################################################################################
# Dependency Checks
################################################################################

command -v "$TF" >/dev/null || {

    echo "Terraform executable not found: $TF"

    exit 1

}

command -v az >/dev/null || {

    echo "Azure CLI not installed."

    exit 1

}

################################################################################
# Azure Login Check
################################################################################

if ! az account show >/dev/null 2>&1; then

    echo "Please login first."

    echo

    echo "az login"

    exit 1

fi

################################################################################
# Terraform Init
################################################################################

echo
echo "Initializing environment: $ENVIRONMENT"
echo

cd "$ENVIRONMENT_DIR"

"$TF" init \
    -upgrade \
    -backend-config="$BACKEND_CONFIG"

echo
echo "Initialization complete."
