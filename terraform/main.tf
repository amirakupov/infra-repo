provider "kubernetes" {
  config_path = var.kubeconfig_path
}

provider "helm" {
  kubernetes {
    config_path = var.kubeconfig_path
  }
}

# --- Modules ---

module "namespace" {
  source = "./modules/namespace"

  namespace   = var.namespace
  environment = var.environment
  quota       = var.resource_quota
  limit_range = var.limit_range
}

module "rbac" {
  source = "./modules/rbac"

  namespace   = module.namespace.name
  environment = var.environment
}

module "network" {
  source = "./modules/network"

  namespace = module.namespace.name
  enabled   = var.network_policies_enabled
}

# --- Helm Release ---

resource "helm_release" "cms_app" {
  name      = "cms-app"
  namespace = module.namespace.name
  chart     = "${path.module}/../helm/cms-app"

  values = [
    file("${path.module}/../helm/cms-app/values.yaml"),
    file(var.helm_values_file),
  ]

  depends_on = [
    module.namespace,
    module.rbac,
    module.network,
  ]
}
