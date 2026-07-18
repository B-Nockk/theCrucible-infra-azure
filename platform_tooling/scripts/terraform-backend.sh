#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd -- "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"

CONFIG_DIR="$PROJECT_ROOT/config"
TERRAFORM_BACKEND_ENV="$CONFIG_DIR/terraform-backend.env"
AZURE_PROVIDERS_FILE="$CONFIG_DIR/azure-providers.conf"

source "$TERRAFORM_BACKEND_ENV"

# (
#     Microsoft.Resources
#     Microsoft.Storage
#     Microsoft.Network
#     Microsoft.Compute
#     Microsoft.ManagedIdentity
#     Microsoft.KeyVault
#     Microsoft.Insights
#     Microsoft.RecoveryServices
#     Microsoft.network
# )

################################################################################
# Utility Functions
################################################################################

require_command() {
    command -v "$1" >/dev/null 2>&1 || {
        echo "ERROR: Missing dependency '$1'."
        exit 1
    }
}

require_login() {
    if ! az account show >/dev/null 2>&1; then
        echo "You are not logged into Azure."
        echo
        echo "Run:"
        echo "    az login"
        exit 1
    fi
}

subscription_name() {
    az account show --query name -o tsv
}

subscription_id() {
    az account show --query id -o tsv
}

ensure_provider_registered() {

    local provider="$1"

    local state

    state=$(
        az provider show \
            --namespace "$provider" \
            --query registrationState \
            --output tsv
    )

    if [[ "$state" == "Registered" ]]; then
        echo "✓ $provider registered"
        return
    fi

    echo "Registering $provider..."

    az provider register \
        --namespace "$provider"

    echo "Waiting for registration..."

    while true; do

        state=$(
            az provider show \
                --namespace "$provider" \
                --query registrationState \
                --output tsv
        )

        [[ "$state" == "Registered" ]] && break

        sleep 5

    done

    echo "✓ $provider registered"

}
################################################################################
# Backend Functions
################################################################################

ensure_resource_group() {

    if az group exists --name "$RESOURCE_GROUP" | grep -q true; then
        echo "✓ Resource Group exists"
    else
        echo "Creating Resource Group..."
        az group create \
            --name "$RESOURCE_GROUP" \
            --location "$AZURE_REGION" \
            --output table
    fi

}

ensure_storage_account() {

    if az storage account show \
        --resource-group "$RESOURCE_GROUP" \
        --name "$STORAGE_ACCOUNT" >/dev/null 2>&1; then

        echo "✓ Storage Account exists"

    else

        echo "Creating Storage Account..."

        az storage account create \
            --resource-group "$RESOURCE_GROUP" \
            --name "$STORAGE_ACCOUNT" \
            --location "$AZURE_REGION" \
            --sku Standard_LRS \
            --kind StorageV2 \
            --output table
    fi

}

ensure_container() {

    if az storage container exists \
        --name "$CONTAINER" \
        --account-name "$STORAGE_ACCOUNT" \
        --auth-mode login \
        --query exists \
        --output tsv | grep -q true; then

        echo "✓ Backend container exists"

        return

    fi

    echo "Creating backend container..."

    az storage container create \
        --name "$CONTAINER" \
        --account-name "$STORAGE_ACCOUNT" \
        --auth-mode login \
        --output table

}

create_backend() {
    while read -r provider
    do
        ensure_provider_registered "$provider"
    done < "$AZURE_PROVIDERS_FILE"
    ensure_resource_group
    ensure_storage_account
    ensure_container

    echo
    echo "Terraform backend created."
}

destroy_backend() {

    az group delete \
        --name "$RESOURCE_GROUP" \
        --yes \
        --no-wait

    echo "Deletion started."

}

status() {

    echo
    echo "Subscription : $(subscription_name)"
    echo "Subscription ID : $(subscription_id)"
    echo "Resource Group : $RESOURCE_GROUP"
    echo "Storage Account : $STORAGE_ACCOUNT"
    echo "Container : $CONTAINER"
    echo

}

usage() {

cat <<EOF

Terraform Backend Utility

Usage:

terraform-backend.sh create
terraform-backend.sh destroy
terraform-backend.sh status

EOF

}

################################################################################
# Entry Point
################################################################################

require_command az

require_login

case "${1:-}" in

create)
    create_backend
    ;;

destroy)
    destroy_backend
    ;;

status)
    status
    ;;

*)
    usage
    exit 1
    ;;

esac
