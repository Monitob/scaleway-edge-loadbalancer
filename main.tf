# Main configuration for Scaleway Load Balancer with restricted access

# Define required providers
# - Specifies the Scaleway provider with version constraint (~> 2.0)
# - Version constraint allows patch updates but prevents breaking changes
terraform {
  required_providers {
    scaleway = {
      source  = "scaleway/scaleway"
      version = "~> 2.0"
    }
  }
}

# Configure Scaleway provider
# - Sets the region and zone from variables for flexibility
# - Authentication is handled by environment variables or config file
provider "scaleway" {
  # Explicitly set region and zone from variables
  # This ensures consistency with our configuration
  region = var.region
  zone   = var.zone

  # Authentication is handled by environment variables
  # SCW_ACCESS_KEY is set in environment (takes precedence)
  # SCW_SECRET_KEY should be set in environment or config file
}

# Create a public IP for the load balancer
# - This IP will be assigned to the load balancer
# - No additional configuration needed for basic IP creation
resource "scaleway_lb_ip" "lb_ip" {
  # No arguments needed for basic IP creation
}

# Create the load balancer
# - name: Constructed from project_name variable for uniqueness
# - type: Configurable via var.lb_type (e.g., "LB-S", "LB-M")
# - ip_ids: List of IP IDs (updated from deprecated ip_id)
# - tags: Applied from variables for consistent resource tagging
# - private_network: Dynamic block that only creates if var.private_network_id is provided
resource "scaleway_lb" "restricted_lb" {
  name      = "${var.project_name}-restricted-edge-lb"
  type      = var.lb_type
  ip_ids    = [scaleway_lb_ip.lb_ip.id]
  tags      = var.lb_tags

  # Associate with the VPC private network
  private_network {
    private_network_id = scaleway_vpc_private_network.main.id
  }
}

# Backend server configuration
# - lb_id: References the parent load balancer
# - name: Constructed from project_name for identification
# - forward_port: Configurable via variable
# - forward_protocol: Fixed to TCP for this implementation
# - server_ips: List of backend server IPs from variables
# - sticky_sessions: Configurable via variable (true/false)
resource "scaleway_lb_backend" "backend" {
  lb_id = scaleway_lb.restricted_lb.id
  name  = "${var.project_name}-backend-servers"

  forward_port    = var.backend_port
  forward_protocol = "tcp"

  server_ips       = var.backend_server_ips
  sticky_sessions = var.sticky_sessions
}

# Frontend configuration
# - lb_id: References the parent load balancer
# - name: Simple identifier for the frontend
# - inbound_port: Fixed to 443 for HTTPS traffic
# - backend_id: References the backend configuration
resource "scaleway_lb_frontend" "https_frontend" {
  lb_id        = scaleway_lb.restricted_lb.id
  name         = "https-frontend"
  inbound_port = 443
  backend_id   = scaleway_lb_backend.backend.id
}
