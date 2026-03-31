# Scaleway Load Balancer with Restricted Access

This Terraform configuration deploys a Scaleway load balancer with restricted access, ensuring that only traffic from a designated Edge Service can reach the backend servers.

## Architecture Overview

The solution implements a security pattern where:

1. A public load balancer receives internet traffic
2. Network security rules restrict access to only allow traffic from the Edge Service IPs
3. The load balancer forwards traffic to backend servers

This architecture ensures that direct access to the load balancer is prevented, forcing all traffic to flow through the Edge Service which handles SSL offloading and WAF functionality.

## Features

- **Restricted Access**: Security groups limit inbound traffic to specified Edge Service IP addresses
- **High Availability**: Deployed across Scaleway availability zones
- **Health Monitoring**: Built-in health checks to ensure backend server availability
- **SSL/TLS Support**: Option to enable SSL termination with automatic certificate management via Let's Encrypt
- **Scalable**: Configurable load balancer size based on traffic requirements
- **Production-Ready**: Uses stable Scaleway provider resources rather than beta versions

## Prerequisites

Before applying this configuration, ensure you have:

1. A Scaleway account with API access
2. Scaleway CLI installed and configured
3. Terraform installed (version 1.0 or higher)
4. The Edge Service IP addresses that need to access the load balancer
5. Backend server IP addresses

## Configuration

The configuration is controlled by variables defined in `variables.tf`. Key variables include:

- `region`: Scaleway region (e.g., fr-par, nl-ams)
- `zone`: Scaleway zone within the region
- `edge_service_ips`: List of IP addresses or CIDR ranges for the Edge Service
- `backend_server_ips`: List of IP addresses for backend servers
- `project_name`: Name prefix for resources

## Usage

1. Clone this repository
2. Install the required providers:
   ```bash
   terraform init
   ```
3. Review and modify variables in `terraform.tfvars` (create this file based on `terraform.tfvars.example`)
4. Review the execution plan:
   ```bash
   terraform plan
   ```
5. Apply the configuration:
   ```bash
   terraform apply
   ```

## Security Considerations

- The security group is configured with a default deny policy for inbound traffic
- Only HTTPS traffic (port 443) from the specified Edge Service IPs is allowed
- Health checks from Scaleway are permitted
- All outbound traffic is allowed

## Variables

For a complete list of variables and their descriptions, see `variables.tf`.

## Outputs

The configuration exports the following values:

- `load_balancer_id`: The ID of the created load balancer
- `load_balancer_public_ip`: The public IP address of the load balancer
- `load_balancer_name`: The name of the load balancer

## Documentation

For more information about Scaleway Load Balancers and Security Groups, refer to the official documentation:

- [Scaleway Load Balancer Documentation](https://www.scaleway.com/en/docs/load-balancer/)
- [Scaleway Security Groups Documentation](https://www.scaleway.com/en/docs/instances/how-to/use-security-groups/#how-to-edit-a-security-group)

## Support

For issues with this configuration, please open an issue in the repository.
