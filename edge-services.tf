# Scaleway Edge Services Configuration

# Create Edge Services pipeline
# - name: Constructed from project_name variable for uniqueness
# - description: Clear explanation of the pipeline's purpose
# - This pipeline serves as the entry point for the Edge Services
resource "scaleway_edge_services_pipeline" "restricted_edge_pipeline" {
  name = "${var.project_name}-restricted-edge-pipeline"
  description = "Edge pipeline for restricted access services"
}

# Create backend stage for the pipeline
# - pipeline_id: References the parent pipeline created above
# - lb_backend_config: Configuration block for load balancer backend
#   - lb_config: Specific load balancer configuration
#     - id: References the existing load balancer (restricted_lb)
#     - frontend_id: References the HTTPS frontend configuration
#     - is_ssl: Set to true to indicate SSL/TLS termination
#     - zone: Uses the same zone variable as the rest of the infrastructure
# This configuration connects the Edge Services pipeline to the load balancer,
# allowing traffic to flow from the edge network through the pipeline to the load balancer.
resource "scaleway_edge_services_backend_stage" "restricted_backend_stage" {
  pipeline_id = scaleway_edge_services_pipeline.restricted_edge_pipeline.id

  lb_backend_config {
    lb_config {
      id          = scaleway_lb.restricted_lb.id
      frontend_id = scaleway_lb_frontend.https_frontend.id
      is_ssl      = true
      zone        = var.zone
    }
  }
}
