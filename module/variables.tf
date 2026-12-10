variable "secret" {
  type = object({
    region = optional(string)
    # (Optional) Region where the secret is managed.
    description                    = optional(string)
    force_overwrite_replica_secret = optional(bool)
    kms_key_id                     = optional(string)
    name                           = optional(string)
    name_prefix                    = optional(string)
    policy                         = optional(string)
    recovery_window_in_days        = optional(number)

    replica = optional(set(object({
      kms_key_id = optional(string)
      # (Optional) KMS key used to encrypt the replica.
      region = string
      # (Required) Region where the replica is created.
    })))

    type = optional(string)
    # (Optional, Forces new resource) Type of managed external secret.
    tags = optional(map(string))
  })
}

variable "secret_policy" {
  type = object({
    region = optional(string)
    # (Optional) Region where the secret policy is managed.
    policy              = string
    block_public_policy = optional(bool)
  })

  default = null
}

variable "secret_rotation" {
  type = object({
    region = optional(string)
    # (Optional) Region where secret rotation is managed.
    external_secret_rotation_role_arn = optional(string)
    # (Optional) IAM role ARN used to rotate a managed external secret.
    rotate_immediately  = optional(bool)
    rotation_lambda_arn = optional(string)

    external_secret_rotation_metadata = optional(list(object({
      key = string
      # (Required) Metadata key required by the external secret partner.
      value = string
      # (Required) Metadata value for the key.
    })), [])

    rotation_rules = object({
      automatically_after_days = optional(number)
      duration                 = optional(string)
      schedule_expression      = optional(string)
    })
  })

  default = null
}

variable "secret_version" {
  type = object({
    region = optional(string)
    # (Optional) Region where the secret version is managed.
    secret_binary            = optional(string)
    secret_string            = optional(string)
    secret_string_wo         = optional(string)
    secret_string_wo_version = optional(number)
    # (Optional) Version counter used to trigger write-only secret updates.
    version_stages = optional(set(string))
  })

  default = null
}

variable "random_passwords" {
  type = map(object({
    region = optional(string)
    # (Optional) Region used to generate the random password.
    exclude_characters         = optional(string)
    exclude_lowercase          = optional(bool)
    exclude_numbers            = optional(bool)
    exclude_punctuation        = optional(bool)
    exclude_uppercase          = optional(bool)
    include_space              = optional(bool)
    password_length            = optional(number)
    require_each_included_type = optional(bool)
  }))

  default     = {}
  description = "Keyed collection of password generation requests. Passwords are regenerated when the data sources are refreshed and are retained in Terraform state."
}
