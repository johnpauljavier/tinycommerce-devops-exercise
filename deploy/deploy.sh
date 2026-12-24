#!/usr/bin/env bash

set -euo pipefail

trap 'echo "ERROR: Deployment failed at line $LINENO. Exiting." >&2' ERR

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

cd "$PROJECT_DIR"

echo "Starting TinyCommerce deployment..."

echo "Initializing Terraform..."
terraform init

echo "Validating Terraform configuration..."
terraform validate

echo "Applying Terraform changes..."
terraform apply

echo "Running Ansible configuration..."
ansible-playbook -i inventory deploy/site.yml --ask-vault-pass

echo "Deployment completed successfully."
