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

data "docker_image" "mart" {
  name = "terraform-mart:v1"
}

module "mart" {
  source   = "./modules/docker-app"
  for_each = var.environments

  container_name = each.value.container_name
  image_id       = data.docker_image.mart.id
  external_port  = each.value.external_port
}

