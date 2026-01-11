BILLING ENABLEMENT GUIDE
========================

ERROR: BILLING_DISABLED
Project: lane-databricks
Status: Billing not enabled

WHAT THIS MEANS:
Your GCP project requires billing to be enabled before resources can be created. This is a GCP security requirement to prevent accidental resource provisioning.

HOW TO ENABLE BILLING:

Step 1: Go to Google Cloud Console Billing
- Visit: https://console.developers.google.com/billing/enable?project=lane-databricks
- Or manually navigate to: https://console.cloud.google.com/billing

Step 2: Select Your Project
- Project ID: lane-databricks
- If you have multiple projects, select "lane-databricks"

Step 3: Link a Billing Account
- Click "Link Billing Account"
- Select or create a billing account
- Follow the payment method setup process

Step 4: Verify Billing is Enabled
- Go to: https://console.cloud.google.com/project/lane-databricks/settings
- Under "Billing Status" you should see "BILLING ENABLED"

Step 5: Wait for Propagation
- Wait 5-10 minutes for changes to propagate through GCP systems

Step 6: Retry Terraform Apply
cd /Users/user/Desktop/Projects/gcp-terraform-infra/terraform
terraform apply

VERIFICATION COMMANDS:

Check billing status via gcloud:
gcloud billing accounts list
gcloud billing projects describe lane-databricks

Check if APIs are accessible:
gcloud compute networks list --project=lane-databricks

COST INFORMATION:

This project will cost approximately:
- Compute Engine: ~$25-35/month (e2-medium)
- VPC/Networking: Free (included)
- Monitoring: Free tier (150MB/day logs)
- Total estimated: $30-40/month

NOTE: Free trial credits can be used if available

AFTER ENABLING BILLING:

1. Deploy infrastructure:
   cd terraform
   terraform plan
   terraform apply

2. Monitor billing:
   https://console.cloud.google.com/billing

3. Set up billing alerts:
   https://console.cloud.google.com/billing/settings

TROUBLESHOOTING:

If you still see BILLING_DISABLED after enabling:
- Clear Terraform cache: rm -rf .terraform/
- Re-initialize: terraform init
- Wait 10 minutes for propagation
- Try again: terraform plan

If billing is enabled but you want to stop:
- Destroy resources: terraform destroy
- Disable billing to avoid charges

SUPPORT:
- Google Cloud Billing Help: https://cloud.google.com/billing/docs
- Enable Billing: https://cloud.google.com/billing/docs/how-to/modify-project