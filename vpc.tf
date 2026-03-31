# VPC Configuration for Scaleway Infrastructure

# Create a VPC for the infrastructure
resource "scaleway_vpc" "main" {
  name = "${var.project_name}-vpc"
  tags = ["load-balancer", "restricted-access", "edge-service"]
}

# Create a private network within the VPC
resource "scaleway_vpc_private_network" "main" {
  name     = "${var.project_name}-private-network"
  vpc_id   = scaleway_vpc.main.id
  region   = var.region
  tags     = ["load-balancer", "restricted-access", "edge-service"]
}

# Create Public Gateway for SSH access
resource "scaleway_vpc_public_gateway" "main" {
  name     = "${var.project_name}-public-gateway"
  type     = "VPC-GW-S"
  tags     = ["load-balancer", "restricted-access", "edge-service"]
}

# Create gateway network to connect public gateway to private network
resource "scaleway_vpc_gateway_network" "main" {
  gateway_id         = scaleway_vpc_public_gateway.main.id
  private_network_id = scaleway_vpc_private_network.main.id
  enable_masquerade  = true
  ipam_config {
    push_default_route = true
  }
}