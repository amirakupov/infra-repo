output "namespace" {
  description = "The namespace where resources are deployed"
  value       = module.namespace.name
}

output "environment" {
  description = "The current environment"
  value       = var.environment
}

output "helm_release_status" {
  description = "Status of the Helm release"
  value       = helm_release.cms_app.status
}

output "service_accounts" {
  description = "Service accounts created for the application"
  value       = module.rbac.service_account_names
}
