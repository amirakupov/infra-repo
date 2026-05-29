variable "kubeconfig_path" {
  description = "Path to kubeconfig file"
  type        = string
  default     = "~/.kube/config"
}

variable "namespace" {
  description = "Kubernetes namespace for the application"
  type        = string
  default     = "cms"
}

variable "environment" {
  description = "Environment name (dev, staging, prod)"
  type        = string
  default     = "dev"

  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "Environment must be one of: dev, staging, prod."
  }
}

variable "resource_quota" {
  description = "Resource quota for the namespace"
  type = object({
    cpu_requests    = string
    cpu_limits      = string
    memory_requests = string
    memory_limits   = string
    pods            = number
    pvcs            = number
  })
  default = {
    cpu_requests    = "2"
    cpu_limits      = "4"
    memory_requests = "2Gi"
    memory_limits   = "4Gi"
    pods            = 20
    pvcs            = 5
  }
}

variable "limit_range" {
  description = "Default container resource limits"
  type = object({
    default_cpu      = string
    default_memory   = string
    request_cpu      = string
    request_memory   = string
  })
  default = {
    default_cpu    = "250m"
    default_memory = "256Mi"
    request_cpu    = "100m"
    request_memory = "128Mi"
  }
}

variable "helm_values_file" {
  description = "Path to Helm values file for the environment"
  type        = string
  default     = "../helm/cms-app/values-dev.yaml"
}

variable "network_policies_enabled" {
  description = "Enable default-deny network policies"
  type        = bool
  default     = true
}
