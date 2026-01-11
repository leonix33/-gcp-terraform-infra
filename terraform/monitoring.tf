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

# Cloud Logging
resource "google_logging_project_sink" "instance_logs" {
  name        = "${var.environment}-instance-logs"
  destination = "logging.googleapis.com/projects/${var.project_id}/logs/gce_instance_logs"
  project     = var.project_id

  filter = "resource.type = \"gce_instance\""
}