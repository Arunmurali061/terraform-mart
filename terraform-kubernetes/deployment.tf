
resource "kubernetes_deployment_v1" "mart" {
  metadata {
    name      = "terraform-mart"
    namespace = kubernetes_namespace_v1.mart.metadata[0].name

    labels = {
      app = "terraform-mart"
    }
  }

  spec {
    replicas = 2

    selector {
      match_labels = {
        app = "terraform-mart"
      }
    }

    template {
      metadata {
        labels = {
          app = "terraform-mart"
        }
      }

      spec {
        container {
          name              = "terraform-mart"
          image             = "quay.io/arunmdevops/terraform-mart:v1"
          image_pull_policy = "Always"

          port {
            container_port = 80
          }
        }
      }
    }
  }
}
