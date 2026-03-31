# Outputs for Scaleway Load Balancer configuration

output "load_balancer_id" {
  description = "ID of the created load balancer"
  value       = scaleway_lb.restricted_lb.id
}

output "load_balancer_name" {
  description = "Name of the created load balancer"
  value       = scaleway_lb.restricted_lb.name
}

output "load_balancer_public_ip" {
  description = "Public IP address of the load balancer"
  value       = scaleway_lb_ip.lb_ip.id
}

output "load_balancer_frontend_port" {
  description = "Frontend port of the load balancer"
  value       = scaleway_lb_frontend.https_frontend.inbound_port
}

output "backend_name" {
  description = "Name of the backend configuration"
  value       = scaleway_lb_backend.backend.name
}

# Security group output removed as instance security groups are not used
# Security is handled at the VPC level with ACLs and gateway rules

output "region" {
  description = "Region where resources are deployed"
  value       = var.region
}

output "zone" {
  description = "Zone where resources are deployed"
  value       = var.zone
}