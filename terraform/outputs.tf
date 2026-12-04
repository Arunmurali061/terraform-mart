
output "application_url" {
  description = "Terraform Mart website URL"
  value       = "http://localhost:${var.external_port}"
}

output "container_id" {
  description = "Docker container ID"
  value       = docker_container.mart_container.id
}

output "container_name" {
  description = "Docker container name"
  value       = docker_container.mart_container.name
}

output "image_id" {
  description = "Docker image ID"
  value       = docker_image.mart_image.image_id
}

