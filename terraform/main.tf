
terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {
  host = "unix:///var/run/docker.sock"
}

resource "docker_image" "mart_image" {
  name = var.image_name

  build {
    context = "${path.module}/../app"
  }
}

resource "docker_container" "mart_container" {
  name  = var.container_name
  image = docker_image.mart_image.image_id

  ports {
    internal = var.internal_port
    external = var.external_port
  }
}
