terraform {
  required_providers {
    docker = {
      source = "kreuzwerker/docker"
    }
  }
}

resource "docker_container" "app" {
  name  = var.container_name
  image = var.image_id

  ports {
    internal = var.internal_port
    external = var.external_port
    ip       = "127.0.0.1"
  }
}
