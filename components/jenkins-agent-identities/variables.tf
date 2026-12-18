variable "env" {
  description = "Name of the target SDS environment for this managed identity."
  type        = string
}

variable "builtFrom" {
  description = "Compatibility variable for shared pipeline template."
  type        = string
}

variable "product" {
  description = "Compatibility variable for shared pipeline template."
  type        = string
}

variable "expiresAfter" {
  description = "Expiration date for common tags."
  type        = string
  default     = "3000-01-01"
}

variable "location" {
  description = "Azure location for the managed identity."
  type        = string
  default     = "UK South"
}

variable "subscription_id" {
  description = "Target environment subscription ID for managed identity and subscription-level role assignments."
  type        = string
}

variable "cosmos_subscription_id" {
  description = "Subscription containing cosmos db for pipeline metrics"
  type        = string
}

variable "additional_subscription_ids" {
  description = "Additional subscription IDs for managed identity and subscription-level role assignments."
  type        = list(string)
  default     = []
}

variable "managed_identity_name" {
  description = "Managed identity name."
  type        = string
}

variable "managed_identity_resource_group_name" {
  description = "Resource group where the managed identity exists or will be created."
  type        = string
}

variable "create_identity" {
  description = "Whether to create the managed identity (true) or reference an existing one (false)."
  type        = bool
  default     = true
}

variable "manage_contributor_role" {
  description = "Whether to manage the Contributor subscription role assignment."
  type        = bool
  default     = true
}

variable "rbac_admin_roles" {
  description = "Names of built-in or custom Azure roles that the identity should be allowed to assign, delegated via a Role Based Access Control Administrator condition. Role definition GUIDs are looked up dynamically."
  type        = list(string)
  default     = ["Storage Account Contributor", "Storage Blob Data Contributor", "Storage Blob Data Reader", "Cognitive Services OpenAI User", "Cognitive Services User", "Reader", "PostgreSQL Flexible Server Long Term Retention Backup Role", "Cognitive Services User", "Cognitive Services Speech User", "Azure Service Bus Data Sender", "Azure Service Bus Data Receiver", "Azure Service Bus Data Owner", "Azure Managed Redis Flush Operator"]
}

variable "manage_aks_cluster_admin_role" {
  description = "Whether to manage the AKS Cluster Admin subscription role assignment."
  type        = bool
  default     = true
}

variable "private_dns_subscription_id" {
  description = "Subscription ID that hosts the shared private DNS zones."
  type        = string
}

variable "private_dns_resource_group_name" {
  description = "Resource group containing the shared private DNS zones."
  type        = string
}

variable "tags" {
  description = "Optional tags to apply when creating the managed identity."
  type        = map(string)
  default     = {}
}

variable "alerts_subscription_id" {
  description = "Subscription ID that hosts the Slack alerts resource group."
  type        = string
  default     = "6c4d2513-a873-41b4-afdd-b05a33206631"
}

variable "lock_operator_resource_group_names" {
  description = "Resource groups in subscription_id where the identity may read and delete management locks, for pipelines that remove a lock before deploying."
  type        = list(string)
  default     = []
}
