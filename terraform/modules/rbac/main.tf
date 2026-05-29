# Service account for backend application
resource "kubernetes_service_account" "backend" {
  metadata {
    name      = "cms-backend"
    namespace = var.namespace

    labels = {
      "app.kubernetes.io/name"       = "backend"
      "app.kubernetes.io/managed-by" = "terraform"
    }
  }
}

# Service account for CI/CD pipelines
resource "kubernetes_service_account" "cicd" {
  metadata {
    name      = "cms-cicd"
    namespace = var.namespace

    labels = {
      "app.kubernetes.io/name"       = "cicd"
      "app.kubernetes.io/managed-by" = "terraform"
    }
  }
}

# Role: minimal permissions for the backend application
resource "kubernetes_role" "backend" {
  metadata {
    name      = "cms-backend-role"
    namespace = var.namespace
  }

  rule {
    api_groups = [""]
    resources  = ["configmaps", "secrets"]
    verbs      = ["get", "list", "watch"]
  }
}

# Role: permissions for CI/CD pipeline
resource "kubernetes_role" "cicd" {
  metadata {
    name      = "cms-cicd-role"
    namespace = var.namespace
  }

  rule {
    api_groups = [""]
    resources  = ["pods", "services", "configmaps", "secrets", "persistentvolumeclaims"]
    verbs      = ["get", "list", "watch", "create", "update", "patch", "delete"]
  }

  rule {
    api_groups = ["apps"]
    resources  = ["deployments", "statefulsets"]
    verbs      = ["get", "list", "watch", "create", "update", "patch", "delete"]
  }

  rule {
    api_groups = ["route.openshift.io"]
    resources  = ["routes"]
    verbs      = ["get", "list", "watch", "create", "update", "patch", "delete"]
  }
}

# Bind roles to service accounts
resource "kubernetes_role_binding" "backend" {
  metadata {
    name      = "cms-backend-binding"
    namespace = var.namespace
  }

  role_ref {
    api_group = "rbac.authorization.k8s.io"
    kind      = "Role"
    name      = kubernetes_role.backend.metadata[0].name
  }

  subject {
    kind      = "ServiceAccount"
    name      = kubernetes_service_account.backend.metadata[0].name
    namespace = var.namespace
  }
}

resource "kubernetes_role_binding" "cicd" {
  metadata {
    name      = "cms-cicd-binding"
    namespace = var.namespace
  }

  role_ref {
    api_group = "rbac.authorization.k8s.io"
    kind      = "Role"
    name      = kubernetes_role.cicd.metadata[0].name
  }

  subject {
    kind      = "ServiceAccount"
    name      = kubernetes_service_account.cicd.metadata[0].name
    namespace = var.namespace
  }
}
