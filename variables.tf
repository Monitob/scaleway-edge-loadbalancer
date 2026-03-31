# Variables for Scaleway Load Balancer configuration

variable "region" {
  description = "Scaleway region for deploying resources (e.g., fr-par, nl-ams, etc.)"
  type        = string
  default     = "fr-par"
}

variable "zone" {
  description = "Scaleway zone within the region (e.g., fr-par-1, nl-ams-1, etc.)"
  type        = string
  default     = "fr-par-1"
}

variable "project_name" {
  description = "Name of the project, used as prefix for resource names"
  type        = string
  default     = "restricted-edge"
}

variable "edge_service_ips" {
  description = "IP addresses or CIDR blocks of the Edge Service instances that should have access"
  type        = list(string)
  default     = [
    "203.0.113.0/24",  # Example Edge Service IP range
    "198.51.100.0/24"  # Another Edge Service IP range
  ]
}

variable "lb_type" {
  description = "Type of load balancer (lb-s, lb-m, lb-l) based on expected traffic"
  type        = string
  default     = "lb-s"
}

variable "lb_tags" {
  description = "Tags to apply to the load balancer"
  type        = list(string)
  default     = ["restricted", "edge-service"]
}

variable "private_network_id" {
  description = "ID of the private network to associate with the load balancer (optional)"
  type        = string
  default     = ""
}

variable "backend_port" {
  description = "Port on which backend servers are listening"
  type        = number
  default     = 80
}

variable "backend_server_ips" {
  description = "List of IP addresses for the backend servers"
  type        = list(string)
}

variable "sticky_sessions" {
  description = "Method for sticky sessions (none, cookie, table)"
  type        = string
  default     = "none"
}

variable "health_check_port" {
  description = "Port to use for health checks"
  type        = number
  default     = 80
}

variable "health_check_path" {
  description = "Path to use for health checks"
  type        = string
  default     = "/health"
}

variable "health_check_interval" {
  description = "Interval between health checks in seconds"
  type        = number
  default     = 30
}

variable "health_check_timeout" {
  description = "Timeout for health checks in seconds"
  type        = number
  default     = 5
}

variable "health_check_unhealthy_threshold" {
  description = "Number of failed health checks before marking instance as unhealthy"
  type        = number
  default     = 2
}

variable "health_check_healthy_threshold" {
  description = "Number of successful health checks before marking instance as healthy"
  type        = number
  default     = 2
}

variable "enable_ssl" {
  description = "Whether to enable SSL/TLS termination"
  type        = bool
  default     = true
}

variable "acme_domains" {
  description = "List of domains for which to request SSL certificates via ACME"
  type        = list(string)
  default     = []
}