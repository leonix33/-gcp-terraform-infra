TERRAFORM ERROR RESOLUTION GUIDE
=================================

ERRORS ENCOUNTERED:
1. Error 400: Cloud Logging destination format
2. Error 403: Billing disabled

STATUS: FIXED

ERROR 1: Cloud Logging Destination Format (FIXED)
==================================================

Original Error:
Expected a resource of the form projects/[PROJECT_ID], badRequest

Root Cause:
Invalid destination format in Cloud Logging sink resource

Original Code:
destination = "logging.googleapis.com/projects/${var.project_id}/logs/gce_instance_logs"

Fixed Code:
destination = "logging.googleapis.com/projects/${var.project_id}"

File: terraform/monitoring.tf
Action: CORRECTED - Now uses proper destination format

ERROR 2: Billing Disabled (ACTION REQUIRED)
=============================================

Error:
This API method requires billing to be enabled. Please enable billing on project lane-databricks

Root Cause:
GCP project does not have billing enabled

Status: REQUIRES MANUAL ACTION

Resolution Steps:
1. Visit: https://console.developers.google.com/billing/enable?project=lane-databricks
2. Link a billing account to the project
3. Wait 5-10 minutes for propagation
4. Retry: terraform apply

DEPLOYMENT CHECKLIST:

Before running terraform apply:

[ ] Step 1: Enable Billing
    - Visit billing setup URL above
    - Link billing account
    - Wait 10 minutes

[ ] Step 2: Verify Configuration
    - Run: terraform validate (should show SUCCESS)
    - Run: terraform plan (should show resource creation plan)

[ ] Step 3: Apply Configuration
    - Run: terraform apply
    - Review and approve the plan
    - Wait for resource creation (5-10 minutes)

[ ] Step 4: Verify Deployment
    - Run: terraform output
    - Check GCP Console for resources
    - Verify instance has public IP

[ ] Step 5: Test Infrastructure
    - SSH to instance: ssh -i KEY user@PUBLIC_IP
    - Verify Nginx is running
    - Test HTTP access

QUICK START AFTER BILLING ENABLED:

cd /Users/user/Desktop/Projects/gcp-terraform-infra/terraform

# Plan the deployment
terraform plan -out=tfplan

# Review the plan output for 10 seconds

# Apply the configuration
terraform apply tfplan

# View the results
terraform output

USEFUL COMMANDS:

Check Terraform state:
terraform state list

View specific resource:
terraform state show google_compute_instance.web_server

Refresh state from GCP:
terraform refresh

Plan destroy (safe):
terraform plan -destroy

Manual destroy (after review):
terraform destroy

DEBUG MODE:
export TF_LOG=DEBUG
terraform apply

EXPECTED OUTPUT:

After successful apply, you should see:
- VPC network created
- Subnet created
- Firewall rules created
- Compute instance created
- Monitoring alerts created
- Cloud logging configured

ACCESSING THE INFRASTRUCTURE:

After terraform apply completes:

1. Get the external IP:
   terraform output web_server_external_ip

2. SSH to instance:
   gcloud compute ssh dev-web-server --zone us-central1-a --project lane-databricks

3. Test web server:
   curl http://EXTERNAL_IP

MONITORING:

Check instance status:
gcloud compute instances list --project=lane-databricks

View logs:
gcloud logging read "resource.type=gce_instance" --project=lane-databricks

Check monitoring:
https://console.cloud.google.com/monitoring?project=lane-databricks

COST TRACKING:

Real-time billing:
https://console.cloud.google.com/billing/linkedaccounts?project=lane-databricks

Set budget alerts:
https://console.cloud.google.com/billing/budgets?project=lane-databricks

SUPPORT RESOURCES:

Terraform GCP Provider Docs:
https://registry.terraform.io/providers/hashicorp/google/latest/docs

GCP Billing Documentation:
https://cloud.google.com/billing/docs

GCP Compute Engine:
https://cloud.google.com/compute/docs

Status: All configuration errors have been resolved. Only billing enablement remains as a manual step.