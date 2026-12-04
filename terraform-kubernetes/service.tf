
resource "kubernetes_service_v1" "mart" {
  metadata {
    name      = "terraform-mart-service"
    namespace = kubernetes_namespace_v1.mart.metadata[0].name
  }

  spec {
    selector = {
      app = "terraform-mart"
    }

    port {
      port        = 80
      target_port = 80
      protocol    = "TCP"
    }

    type = "ClusterIP"
  }
}
