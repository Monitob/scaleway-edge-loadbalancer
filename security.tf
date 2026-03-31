# Security configuration is handled at the VPC level
# Instance security groups are not used for private network connections
# SSH access will be configured through VPC Public Gateway
# See: https://registry.terraform.io/providers/scaleway/scaleway/latest/docs/resources/vpc_public_gateway

# Associate the security group with the load balancer
# Note: Scaleway load balancer security is typically handled through the load balancer configuration
# but we create the security group for any associated instances

# The following outputs have been removed because they are defined in outputs.tf
# output "security_group_id" {
#   description = "ID of the created security group"
#   value       = scaleway_instance_security_group.lb_security_group.id
# }
#
# output "security_group_name" {
#   description = "Name of the created security group"
#   value       = scaleway_instance_security_group.lb_security_group.name
# }