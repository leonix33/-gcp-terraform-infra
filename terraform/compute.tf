# Compute Engine Instance
resource "google_compute_instance" "web_server" {
  name         = "${var.environment}-web-server"
  machine_type = var.machine_type
  zone         = "${var.region}-a"
  project      = var.project_id

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-12"
      size  = 20
    }
  }

  network_interface {
    network     = google_compute_network.vpc_network.id
    subnetwork  = google_compute_subnetwork.subnet.id
    
    access_config {
      // Ephemeral public IP
    }
  }

  metadata_startup_script = <<-EOT
    #!/bin/bash
    apt-get update
    apt-get install -y nginx
    systemctl start nginx
    systemctl enable nginx
  EOT

  tags = ["web", "${var.environment}"]

  labels = {
    environment = var.environment
    managed_by  = "terraform"
  }
}