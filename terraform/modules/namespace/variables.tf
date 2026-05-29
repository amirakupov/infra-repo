variable "namespace" {
  description = "Namespace name"
  type        = string
}

variable "environment" {
  description = "Environment name"
  type        = string
}

variable "quota" {
  description = "Resource quota configuration"
  type = object({
    cpu_requests    = string
    cpu_limits      = string
    memory_requests = string
    memory_limits   = string
    pods            = number
    pvcs            = number
  })
}

variable "limit_range" {
  description = "Default container limits"
  type = object({
    default_cpu    = string
    default_memory = string
    request_cpu    = string
    request_memory = string
  })
}
