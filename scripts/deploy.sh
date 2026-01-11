#!/bin/bash

# GCP Terraform Deployment Script
# Automates plan, review, and apply workflow

set -e

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TERRAFORM_DIR="$PROJECT_DIR/terraform"

echo "=================================================="
echo "GCP Terraform Deployment Script"
echo "=================================================="
echo ""

cd "$TERRAFORM_DIR"

echo "Step 1: Validating Terraform configuration..."
terraform validate

echo ""
echo "Step 2: Formatting Terraform files..."
terraform fmt -recursive

echo ""
echo "Step 3: Creating Terraform plan..."
terraform plan -out=tfplan

echo ""
echo "Step 4: Review the plan above and press Enter to continue, or Ctrl+C to cancel..."
read -r

echo ""
echo "Step 5: Applying Terraform configuration..."
terraform apply tfplan

echo ""
echo "Step 6: Displaying outputs..."
terraform output

echo ""
echo "✓ Deployment complete!"