resource "kubernetes_deployment_v1" "postgres_exporter" {
  metadata {
    name = "postgres-exporter"
  }

  spec {
    replicas = 1

    selector {
      match_labels = {
        app = "postgres-exporter"
      }
    }

    template {
      metadata {
        labels = {
          app = "postgres-exporter"
        }
      }

      spec {
        container {
          resources {
            requests = {
              cpu    = "50m"
              memory = "64Mi"
            }
            limits = {
              cpu    = "250m"
              memory = "128Mi"
            }
          }

          name  = "postgres-exporter"
          image = "quay.io/prometheuscommunity/postgres-exporter:v0.15.0"

          port {
            container_port = 9187
          }

          env {
            name  = "DATA_SOURCE_URI"
            value = "db:5432/${var.postgres_db}?sslmode=disable"
          }

          env {
            name  = "DATA_SOURCE_USER"
            value = var.postgres_user
          }

          env {
            name = "DATA_SOURCE_PASS"

            value_from {
              secret_key_ref {
                name = "app-secrets"
                key  = "POSTGRES_PASSWORD"
              }
            }
          }
        }
      }
    }
  }
}

resource "kubernetes_service_v1" "postgres_exporter" {
  metadata {
    name = "postgres-exporter"
  }

  spec {
    selector = {
      app = "postgres-exporter"
    }

    port {
      port        = 9187
      target_port = 9187
    }
  }
}

