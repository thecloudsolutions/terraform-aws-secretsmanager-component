variable "region" {
  type        = string
  default     = null
  description = "(Optional) Region where this resource is managed. Defaults to the Region set in the provider configuration."
}

variable "policy" {
  type        = string
  description = "(Required) Valid JSON document representing a resource policy. For more information about building AWS IAM policy documents with Terraform, see the AWS IAM Policy Document Guide. Unlike aws_secretsmanager_secret, where policy can be set to \"{}\" to delete the policy, \"{}\" is not a valid policy since policy is required."
}

variable "secret_arn" {
  type        = string
  description = "(Required) Secret ARN."
}

variable "block_public_policy" {
  type        = bool
  default     = null
  description = "(Optional) Makes an optional API call to Zelkova to validate the Resource Policy to prevent broad access to your secret."
}
