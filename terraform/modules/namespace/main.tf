resource "kubernetes_namespace" "this" {
  metadata {
    name = var.namespace

    labels = {
      environment                    = var.environment
      "app.kubernetes.io/managed-by" = "terraform"
    }
  }
}

resource "kubernetes_resource_quota" "this" {
  metadata {
    name      = "${var.namespace}-quota"
    namespace = kubernetes_namespace.this.metadata[0].name
  }

  spec {
    hard = {
      "requests.cpu"    = var.quota.cpu_requests
      "limits.cpu"      = var.quota.cpu_limits
      "requests.memory" = var.quota.memory_requests
      "limits.memory"   = var.quota.memory_limits
      pods              = var.quota.pods
      "persistentvolumeclaims" = var.quota.pvcs
    }
  }
}

resource "kubernetes_limit_range" "this" {
  metadata {
    name      = "${var.namespace}-limits"
    namespace = kubernetes_namespace.this.metadata[0].name
  }

  spec {
    limit {
      type = "Container"

      default = {
        cpu    = var.limit_range.default_cpu
        memory = var.limit_range.default_memory
      }

      default_request = {
        cpu    = var.limit_range.request_cpu
        memory = var.limit_range.request_memory
      }
    }
  }
}
