output "container_id" {
  value = docker_container.app.id
}

output "application_url" {
  value = "http://localhost:${var.external_port}"
}
