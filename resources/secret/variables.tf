variable "region" {
  type        = string
  default     = null
  description = "(Optional) Region where this resource is managed. Defaults to the Region set in the provider configuration."
}

variable "description" {
  type        = string
  default     = null
  description = "(Optional) Description of the secret."
}

variable "force_overwrite_replica_secret" {
  type        = bool
  default     = null
  description = "(Optional) Accepts boolean value to specify whether to overwrite a secret with the same name in the destination Region."
}

variable "kms_key_id" {
  type        = string
  default     = null
  description = "(Optional) ARN or Id of the AWS KMS key to be used to encrypt the secret values in the versions stored in this secret. If you don't specify this value, then Secrets Manager defaults to using the AWS account's default KMS key (the one named aws/secretsmanager). If the default KMS key with that name doesn't yet exist, then AWS Secrets Manager creates it for you automatically the first time."
}

variable "name" {
  type        = string
  default     = null
  description = "(Optional) Friendly name of the new secret. The secret name can consist of uppercase letters, lowercase letters, digits, and any of the following characters: /_+=.@- Conflicts with name_prefix."
}

variable "name_prefix" {
  type        = string
  default     = null
  description = "(Optional) Creates a unique name beginning with the specified prefix. Conflicts with name."
}

variable "policy" {
  type        = string
  default     = null
  description = "(Optional) Valid JSON document representing a resource policy. For more information about building AWS IAM policy documents with Terraform, see the AWS IAM Policy Document Guide. Removing policy from your configuration or setting policy to null or an empty string (i.e., policy = \"\") will not delete the policy since it could have been set by aws_secretsmanager_secret_policy. To delete the policy, set it to {} (an empty JSON document)."
}

variable "recovery_window_in_days" {
  type        = number
  default     = null
  description = "(Optional) Number of days that AWS Secrets Manager waits before it can delete the secret. This value can be 0 to force deletion without recovery or range from 7 to 30 days. The default value is 30."
}

variable "replica" {
  type = set(object({
    # (Optional) ARN, Key ID, or Alias of the AWS KMS key within the region secret is replicated to. If one is not specified, then Secrets Manager defaults to using the AWS account's default KMS key (aws/secretsmanager) in the region or creates one for use if non-existent.
    kms_key_id = optional(string)

    # (Required) Region for replicating the secret.
    region = string
  }))
  default     = null
  description = "(Optional) Configuration block to support secret replication."
}

variable "type" {
  type        = string
  default     = null
  description = "(Optional, Forces new resource) Type of managed external secret. Valid values are SalesforceClientSecret, BigIDClientSecret, and SnowflakeKeyPairAuthentication."
}

variable "tags" {
  type        = map(string)
  default     = null
  description = "(Optional) A map of tags assigned to all modules."
}
