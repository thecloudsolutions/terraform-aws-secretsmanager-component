variable "region" {
  type        = string
  default     = null
  description = "(Optional) Region where this resource is managed. Defaults to the Region set in the provider configuration."
}

variable "secret_binary" {
  type        = string
  default     = null
  sensitive   = true
  description = "(Optional) Base64-encoded binary data to encrypt and store in this version of the secret. Required if neither secret_string nor secret_string_wo is set. Conflicts with secret_string and secret_string_wo."
}

variable "secret_id" {
  type        = string
  description = "(Required) Specifies the secret to which you want to add a new version. You can specify either the Amazon Resource Name (ARN) or the friendly name of the secret. The secret must already exist."
}

variable "secret_string" {
  type        = string
  default     = null
  sensitive   = true
  description = "(Optional) Text data to encrypt and store in this version of the secret. Required if neither secret_binary nor secret_string_wo is set. Conflicts with secret_binary and secret_string_wo."
}

variable "secret_string_wo" {
  type        = string
  default     = null
  sensitive   = true
  description = "(Optional, Write-Only) Text data to encrypt and store without retaining it in this resource's state. Requires secret_string_wo_version and Terraform 1.11 or later. Conflicts with secret_binary and secret_string."
}

variable "secret_string_wo_version" {
  type        = number
  default     = null
  description = "(Optional) Version counter required with secret_string_wo. Increment this value to create a new secret version when the write-only value changes."
}

variable "version_stages" {
  type        = set(string)
  default     = null
  description = "(Optional) Specifies a list of staging labels that are attached to this version of the secret. A staging label must be unique to a single version of the secret. If you specify a staging label that's already associated with a different version of the same secret then that staging label is automatically removed from the other version and attached to this version. If you do not specify a value, then AWS Secrets Manager automatically moves the staging label AWSCURRENT to this new version on creation."
}
