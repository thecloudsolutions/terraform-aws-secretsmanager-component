variable "region" {
  type        = string
  default     = null
  description = "(Optional) Region where this resource is managed. Defaults to the Region set in the provider configuration."
}

variable "external_secret_rotation_metadata" {
  type = list(object({
    key = string
    # (Required) Metadata key required by the external secret partner.
    value = string
    # (Required) Metadata value for the key.
  }))
  default     = []
  description = "(Optional) Metadata required by the external secret partner."
}

variable "external_secret_rotation_role_arn" {
  type        = string
  default     = null
  description = "(Optional) ARN of the IAM role that allows Secrets Manager to rotate a managed external secret."
}

variable "rotate_immediately" {
  type        = bool
  default     = null
  description = "(Optional) Specifies whether to rotate the secret immediately or wait until the next scheduled rotation window. For secrets that use a Lambda rotation function to rotate, if you don't immediately rotate the secret, Secrets Manager tests the rotation configuration by running the testSecret step (https://docs.aws.amazon.com/secretsmanager/latest/userguide/rotate-secrets_how.html) of the Lambda rotation function. The test creates an AWSPENDING version of the secret and then removes it. Defaults to true."
}

variable "rotation_lambda_arn" {
  type        = string
  default     = null
  description = "(Optional) Specifies the ARN of the Lambda function that can rotate the secret. Must be supplied if the secret is not managed by AWS."
}

variable "rotation_rules" {
  type = object({
    automatically_after_days = optional(number)
    # (Optional) Specifies the number of days between automatic scheduled rotations of the secret. Specify exactly one of automatically_after_days and schedule_expression.
    duration = optional(string)
    # (Optional) - The length of the rotation window in hours. For example, 3h for a three hour window.
    schedule_expression = optional(string)
    # (Optional) A cron() or rate() expression that defines the schedule for rotating your secret. Either automatically_after_days or schedule_expression must be specified.
  })
  description = "(Required) A structure that defines the rotation configuration for this secret."
}

variable "secret_id" {
  type        = string
  description = "(Required) ARN or friendly name of the secret whose rotation is managed. The secret must already exist."
}
