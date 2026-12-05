
terraform {
  required_providers {
    helm = {
      source  = "hashicorp/helm"
      version = "~> 2.0"
    }
  }
}

provider "helm" {
  kubernetes {
    config_path    = "~/.kube/config"
    config_context = "minikube"
  }
}

resource "helm_release" "mart" {
  name             = "terraform-mart-helm"
  chart            = "${path.module}/mart-chart"
  namespace        = "terraform-mart-helm"
  create_namespace = true

  values = [
    file("${path.module}/mart-chart/values.yaml")
  ]

  wait    = true
  timeout = 300
}
