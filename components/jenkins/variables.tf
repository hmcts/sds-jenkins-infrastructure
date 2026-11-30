variable "env" {
  description = "Name of the environment to deploy the resource."
  type        = string
}
variable "product" {
  description = "Name of the product."
  type        = string
}

variable "location" {
  description = "Azure location to deploy the resource"
  type        = string
  default     = "UK South"
}

variable "builtFrom" {
  description = "Name of the GitHub repository this application is being built from."
  type        = string
}

variable "private_dns_subscription_id" {}

variable "servicebus_enable_private_endpoint" {
  description = "Enable private endpoint."
  default     = true
}
variable "queue_name" {
  default     = "jenkins"
  description = "Name of the servicebus Queue."
}
variable "zone_redundant" {
  description = "Enable Zone redundancy."
  default     = false
}
variable "disk_storage_account_type" {
  description = "Storage account type for the Jenkins managed disk. Use Premium_ZRS for zone-redundant storage (required when nodes span multiple availability zones)."
  default     = "Premium_LRS"
}
variable "enable_workflow" {
  description = "Enable workflow"
  default     = true
}
variable "expiresAfter" {
  description = "Expiration date"
  default     = "3000-01-01"
}

variable "subscription_id" {
  description = "Subscription to run against"
  type        = string
}

variable "enable_courtfines_private_config_identity" {
  description = "Create the dedicated Court Fines mapping-loader identity and scoped Azure access in PTL."
  type        = bool
  default     = false
}
