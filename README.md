# GCP Terraform Infrastructure

Terraform-driven workspace automation for Google Cloud Platform. Automated deployment of compute, networking, storage, and monitoring resources.

## Project Structure

```
gcp-terraform-infra/
├── terraform/              # Terraform configuration files
│   ├── main.tf            # Provider and main resources
│   ├── variables.tf       # Input variables
│   ├── outputs.tf         # Output values
│   ├── networking.tf      # VPC and networking resources
│   ├── compute.tf         # Compute Engine instances
│   └── monitoring.tf      # Monitoring and logging
├── kubernetes/            # GKE manifests (if needed)
├── scripts/              # Deployment and utility scripts
├── state/                # Terraform state storage location
└── docs/                 # Documentation
```

## Prerequisites

- Google Cloud SDK (gcloud CLI) installed and authenticated
- Terraform >= 1.0
- Active GCP project with billing enabled
- Appropriate IAM permissions

## Getting Started

### 1. Authenticate with GCP
```bash
gcloud auth login
gcloud config set project YOUR_PROJECT_ID
```

### 2. Initialize Terraform
```bash
cd terraform
terraform init
```

### 3. Plan and Apply
```bash
terraform plan -out=tfplan
terraform apply tfplan
```

### 4. Run Drift Detection
```bash
terraform refresh
terraform plan  # Shows any drift from actual infrastructure
```

## Drift Detection

To detect infrastructure drift between your Terraform configuration and actual GCP resources:

```bash
cd terraform
terraform refresh
terraform plan
```

Any resources that have been modified outside of Terraform will show up in the plan output.

## State Management

Terraform state files are stored in the `state/` directory. For production:
- Use GCS backend for remote state
- Enable state locking
- Configure backup retention

## Cleanup

To destroy all managed resources:
```bash
terraform destroy
```

## Best Practices

- Always run `terraform plan` before `terraform apply`
- Use workspaces for multiple environments (dev, staging, prod)
- Store sensitive data in terraform.tfvars (add to .gitignore)
- Regularly run drift detection
- Document all custom modules