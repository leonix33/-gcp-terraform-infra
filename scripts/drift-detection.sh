#!/bin/bash

# GCP Terraform Drift Detection Script
# This script helps identify infrastructure drift between Terraform state and actual GCP resources

set -e

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TERRAFORM_DIR="$PROJECT_DIR/terraform"

echo "=================================================="
echo "GCP Terraform Drift Detection"
echo "=================================================="
echo ""

# Change to terraform directory
cd "$TERRAFORM_DIR"

# Check if terraform is initialized
if [ ! -d ".terraform" ]; then
    echo "ERROR: Terraform not initialized. Run 'terraform init' first."
    exit 1
fi

echo "Step 1: Refreshing Terraform state from GCP..."
echo "---"
terraform refresh
echo ""

echo "Step 2: Detecting drift..."
echo "---"
PLAN_OUTPUT=$(terraform plan -no-color 2>&1 || true)

if echo "$PLAN_OUTPUT" | grep -q "No changes"; then
    echo "✓ No drift detected! Infrastructure matches configuration."
    echo ""
    exit 0
else
    echo "⚠ Drift detected! Review the changes below:"
    echo ""
    echo "$PLAN_OUTPUT"
    echo ""
    exit 1
fi