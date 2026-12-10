variable "secretsmanager_map" {
  type = map(object({
    secret = object({
      region                         = optional(string)
      description                    = optional(string)
      force_overwrite_replica_secret = optional(bool)
      kms_key_id                     = optional(string)
      name                           = optional(string)
      name_prefix                    = optional(string)
      policy                         = optional(string)
      recovery_window_in_days        = optional(number)

      replica = optional(set(object({
        kms_key_id = optional(string)
        region     = string
      })))

      type = optional(string)
      tags = optional(map(string))
    })

    secret_policy = optional(object({
      region              = optional(string)
      policy              = string
      block_public_policy = optional(bool)
    }))

    secret_rotation = optional(object({
      region                            = optional(string)
      external_secret_rotation_role_arn = optional(string)
      rotate_immediately                = optional(bool)
      rotation_lambda_arn               = optional(string)

      external_secret_rotation_metadata = optional(list(object({
        key   = string
        value = string
      })), [])

      rotation_rules = object({
        automatically_after_days = optional(number)
        duration                 = optional(string)
        schedule_expression      = optional(string)
      })
    }))

    secret_version = optional(object({
      region                   = optional(string)
      secret_binary            = optional(string)
      secret_string            = optional(string)
      secret_string_wo         = optional(string)
      secret_string_wo_version = optional(number)
      version_stages           = optional(set(string))
    }))

    random_passwords = optional(map(object({
      region                     = optional(string)
      exclude_characters         = optional(string)
      exclude_lowercase          = optional(bool)
      exclude_numbers            = optional(bool)
      exclude_punctuation        = optional(bool)
      exclude_uppercase          = optional(bool)
      include_space              = optional(bool)
      password_length            = optional(number)
      require_each_included_type = optional(bool)
    })), {})
  }))

  description = "Keyed collection of secretsmanager definitions"
}
