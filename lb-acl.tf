# Load Balancer Access Control Lists (ACLs)

# Configure ACLs to restrict access to the load balancer frontend
# Only allows traffic from specific sources

# Allow traffic from Scaleway Edge Services
# The Edge Services act as the public entry point and security gateway
resource "scaleway_lb_acl" "edge_services_access" {
  frontend_id = scaleway_lb_frontend.https_frontend.id
  name        = "${var.project_name}-edge-access"
  description = "Allow traffic from Edge Services to load balancer"
  index       = 0

  # Allow traffic from Edge Services
  # Using Scaleway's infrastructure IP ranges
  # This should be updated with actual Edge Services IPs when available
  action {
    type = "allow"
  }

  match {
    # Using Scaleway's infrastructure IP ranges
    # This covers potential Edge Services IP ranges
    ip_subnet = ["198.18.0.0/16"]
  }
}

# Allow health checks from Scaleway
# Required for Scaleway to monitor the health of your load balancer
resource "scaleway_lb_acl" "health_check_access" {
  frontend_id = scaleway_lb_frontend.https_frontend.id
  name        = "${var.project_name}-health-check"
  description = "Allow health checks from Scaleway"
  index       = 10

  action {
    type = "allow"
  }

  match {
    # Scaleway health checks typically come from internal IPs
    ip_subnet = ["10.0.0.0/8"]
  }
}

# Deny all other traffic
# This is the default behavior, but we make it explicit
resource "scaleway_lb_acl" "deny_all" {
  frontend_id = scaleway_lb_frontend.https_frontend.id
  name        = "${var.project_name}-deny-all"
  description = "Deny all other traffic not explicitly allowed"
  index       = 20

  action {
    type = "deny"
  }
}