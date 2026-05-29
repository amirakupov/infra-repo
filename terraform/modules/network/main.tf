# Default deny all ingress traffic
# Every pod must have an explicit NetworkPolicy to receive traffic
resource "kubernetes_network_policy" "default_deny" {
  count = var.enabled ? 1 : 0

  metadata {
    name      = "default-deny-ingress"
    namespace = var.namespace
  }

  spec {
    pod_selector {}

    policy_types = ["Ingress"]
  }
}

# Allow traffic from OpenShift router (for Routes to work)
resource "kubernetes_network_policy" "allow_from_router" {
  count = var.enabled ? 1 : 0

  metadata {
    name      = "allow-from-openshift-router"
    namespace = var.namespace
  }

  spec {
    pod_selector {}

    ingress {
      from {
        namespace_selector {
          match_labels = {
            "network.openshift.io/policy-group" = "ingress"
          }
        }
      }
    }

    policy_types = ["Ingress"]
  }
}

# Allow intra-namespace traffic between application pods
resource "kubernetes_network_policy" "allow_same_namespace" {
  count = var.enabled ? 1 : 0

  metadata {
    name      = "allow-same-namespace"
    namespace = var.namespace
  }

  spec {
    pod_selector {}

    ingress {
      from {
        pod_selector {}
      }
    }

    policy_types = ["Ingress"]
  }
}
