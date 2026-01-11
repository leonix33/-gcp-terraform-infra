# Cloud Monitoring Alert Policy
resource "google_monitoring_alert_policy" "cpu_utilization" {
  display_name = "${var.environment}-high-cpu-alert"
  project      = var.project_id
  combiner     = "OR"

  conditions {
    display_name = "High CPU Utilization"

    condition_threshold {
      filter          = "resource.type = \"gce_instance\" AND metric.type = \"compute.googleapis.com/instance/cpu/utilization\" AND resource.labels.instance_id = \"${google_compute_instance.web_server.id}\""
      duration        = "300s"
      comparison      = "COMPARISON_GT"
      threshold_value = 0.8

      aggregations {
        alignment_period  = "60s"
        per_series_aligner = "ALIGN_MEAN"
      }
    }
  }

  notification_channels = []

  documentation {
    content   = "High CPU utilization detected on instance ${var.environment}-web-server"
    mime_type = "text/markdown"
  }
}

# Note: Cloud Logging sink requires a different destination project
# For production setups, configure a BigQuery or Cloud Storage destination
# See: https://cloud.google.com/logging/docs/routing/overview