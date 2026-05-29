output "service_account_names" {
  description = "Names of created service accounts"
  value = [
    kubernetes_service_account.backend.metadata[0].name,
    kubernetes_service_account.cicd.metadata[0].name,
  ]
}
