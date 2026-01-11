output "vpc_network_id" {
  description = "VPC Network ID"
  value       = google_compute_network.vpc_network.id
}

output "subnet_id" {
  description = "Subnet ID"
  value       = google_compute_subnetwork.subnet.id
}

output "web_server_internal_ip" {
  description = "Internal IP of web server"
  value       = google_compute_instance.web_server.network_interface[0].network_ip
}

output "web_server_external_ip" {
  description = "External IP of web server"
  value       = google_compute_instance.web_server.network_interface[0].access_config[0].nat_ip
}

output "web_server_instance_id" {
  description = "Instance ID of web server"
  value       = google_compute_instance.web_server.id
}