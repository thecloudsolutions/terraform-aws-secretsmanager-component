## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.15.8 |
| <a name="requirement_aws"></a> [aws](#requirement\_aws) | >= 6.60.0 |

## Modules

| Name | Source | Version |
|------|--------|---------|
| <a name="module_secretsmanager"></a> [secretsmanager](#module\_secretsmanager) | ./module | n/a |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_secretsmanager_map"></a> [secretsmanager\_map](#input\_secretsmanager\_map) | Keyed collection of secretsmanager definitions | <pre>map(object({<br/>    secret = object({<br/>      region                         = optional(string)<br/>      description                    = optional(string)<br/>      force_overwrite_replica_secret = optional(bool)<br/>      kms_key_id                     = optional(string)<br/>      name                           = optional(string)<br/>      name_prefix                    = optional(string)<br/>      policy                         = optional(string)<br/>      recovery_window_in_days        = optional(number)<br/><br/>      replica = optional(set(object({<br/>        kms_key_id = optional(string)<br/>        region     = string<br/>      })))<br/><br/>      type = optional(string)<br/>      tags = optional(map(string))<br/>    })<br/><br/>    secret_policy = optional(object({<br/>      region              = optional(string)<br/>      policy              = string<br/>      block_public_policy = optional(bool)<br/>    }))<br/><br/>    secret_rotation = optional(object({<br/>      region                            = optional(string)<br/>      external_secret_rotation_role_arn = optional(string)<br/>      rotate_immediately                = optional(bool)<br/>      rotation_lambda_arn               = optional(string)<br/><br/>      external_secret_rotation_metadata = optional(list(object({<br/>        key   = string<br/>        value = string<br/>      })), [])<br/><br/>      rotation_rules = object({<br/>        automatically_after_days = optional(number)<br/>        duration                 = optional(string)<br/>        schedule_expression      = optional(string)<br/>      })<br/>    }))<br/><br/>    secret_version = optional(object({<br/>      region                   = optional(string)<br/>      secret_binary            = optional(string)<br/>      secret_string            = optional(string)<br/>      secret_string_wo         = optional(string)<br/>      secret_string_wo_version = optional(number)<br/>      version_stages           = optional(set(string))<br/>    }))<br/><br/>    random_passwords = optional(map(object({<br/>      region                     = optional(string)<br/>      exclude_characters         = optional(string)<br/>      exclude_lowercase          = optional(bool)<br/>      exclude_numbers            = optional(bool)<br/>      exclude_punctuation        = optional(bool)<br/>      exclude_uppercase          = optional(bool)<br/>      include_space              = optional(bool)<br/>      password_length            = optional(number)<br/>      require_each_included_type = optional(bool)<br/>    })), {})<br/>  }))</pre> | n/a | yes |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_secretsmanager_secret_ids"></a> [secretsmanager\_secret\_ids](#output\_secretsmanager\_secret\_ids) | ARN of the secret. |
| <a name="output_secretsmanager_secret_arns"></a> [secretsmanager\_secret\_arns](#output\_secretsmanager\_secret\_arns) | ARN of the secret. |
| <a name="output_secretsmanager_secret_names"></a> [secretsmanager\_secret\_names](#output\_secretsmanager\_secret\_names) | Names of the secrets. |
| <a name="output_secretsmanager_secret_regions"></a> [secretsmanager\_secret\_regions](#output\_secretsmanager\_secret\_regions) | Regions where the secrets are managed. |
| <a name="output_secretsmanager_secret_replicas"></a> [secretsmanager\_secret\_replicas](#output\_secretsmanager\_secret\_replicas) | Replica Regions, KMS key IDs, last accessed dates, statuses, and status messages. |
| <a name="output_secretsmanager_secret_replica_last_accessed_dates"></a> [secretsmanager\_secret\_replica\_last\_accessed\_dates](#output\_secretsmanager\_secret\_replica\_last\_accessed\_dates) | Dates when the secrets were last accessed in the replica Regions. |
| <a name="output_secretsmanager_secret_replica_statuses"></a> [secretsmanager\_secret\_replica\_statuses](#output\_secretsmanager\_secret\_replica\_statuses) | Replication statuses: InProgress, Failed, or InSync. |
| <a name="output_secretsmanager_secret_replica_status_messages"></a> [secretsmanager\_secret\_replica\_status\_messages](#output\_secretsmanager\_secret\_replica\_status\_messages) | Messages describing the replication statuses. |
| <a name="output_secretsmanager_secret_tags_all"></a> [secretsmanager\_secret\_tags\_all](#output\_secretsmanager\_secret\_tags\_all) | Map of tags assigned to the resource, including those inherited from the provider default\_tags configuration block. |
| <a name="output_secretsmanager_secret_policy_ids"></a> [secretsmanager\_secret\_policy\_ids](#output\_secretsmanager\_secret\_policy\_ids) | Amazon Resource Name (ARN) of the secret. |
| <a name="output_secretsmanager_secret_rotation_ids"></a> [secretsmanager\_secret\_rotation\_ids](#output\_secretsmanager\_secret\_rotation\_ids) | Amazon Resource Name (ARN) of the secret. |
| <a name="output_secretsmanager_secret_rotation_rotation_enabled"></a> [secretsmanager\_secret\_rotation\_rotation\_enabled](#output\_secretsmanager\_secret\_rotation\_rotation\_enabled) | Specifies whether automatic rotation is enabled for this secret. |
| <a name="output_secretsmanager_secret_version_arns"></a> [secretsmanager\_secret\_version\_arns](#output\_secretsmanager\_secret\_version\_arns) | The ARN of the secret. |
| <a name="output_secretsmanager_secret_version_has_secret_string_wos"></a> [secretsmanager\_secret\_version\_has\_secret\_string\_wos](#output\_secretsmanager\_secret\_version\_has\_secret\_string\_wos) | Whether a write-only secret string value is set. |
| <a name="output_secretsmanager_secret_version_secret_arns"></a> [secretsmanager\_secret\_version\_secret\_arns](#output\_secretsmanager\_secret\_version\_secret\_arns) | ARN of the secret. |
| <a name="output_secretsmanager_secret_version_ids"></a> [secretsmanager\_secret\_version\_ids](#output\_secretsmanager\_secret\_version\_ids) | A pipe delimited combination of secret ID and version ID. |
| <a name="output_secretsmanager_secret_version_version_ids"></a> [secretsmanager\_secret\_version\_version\_ids](#output\_secretsmanager\_secret\_version\_version\_ids) | The unique identifier of the version of the secret. |
| <a name="output_secretsmanager_random_passwords"></a> [secretsmanager\_random\_passwords](#output\_secretsmanager\_random\_passwords) | Random password. |
