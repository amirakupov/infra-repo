variable "namespace" {
  description = "Namespace to create network policies in"
  type        = string
}

variable "enabled" {
  description = "Enable network policies"
  type        = bool
  default     = true
}
