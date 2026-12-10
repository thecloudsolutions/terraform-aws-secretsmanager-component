output "secretsmanager_secret_ids" {
  value       = { for secret in keys(module.secretsmanager) : secret => module.secretsmanager[secret].secret_id }
  description = "ARN of the secret."
}

output "secretsmanager_secret_arns" {
  value       = { for secret in keys(module.secretsmanager) : secret => module.secretsmanager[secret].secret_arn }
  description = "ARN of the secret."
}

output "secretsmanager_secret_names" {
  value       = { for secret in keys(module.secretsmanager) : secret => module.secretsmanager[secret].secret_name }
  description = "Names of the secrets."
}

output "secretsmanager_secret_regions" {
  value       = { for secret in keys(module.secretsmanager) : secret => module.secretsmanager[secret].secret_region }
  description = "Regions where the secrets are managed."
}

output "secretsmanager_secret_replicas" {
  value       = { for secret in keys(module.secretsmanager) : secret => module.secretsmanager[secret].secret_replica }
  description = "Replica Regions, KMS key IDs, last accessed dates, statuses, and status messages."
}

output "secretsmanager_secret_replica_last_accessed_dates" {
  value       = { for secret in keys(module.secretsmanager) : secret => module.secretsmanager[secret].secret_replica_last_accessed_date }
  description = "Dates when the secrets were last accessed in the replica Regions."
}

output "secretsmanager_secret_replica_statuses" {
  value       = { for secret in keys(module.secretsmanager) : secret => module.secretsmanager[secret].secret_replica_status }
  description = "Replication statuses: InProgress, Failed, or InSync."
}

output "secretsmanager_secret_replica_status_messages" {
  value       = { for secret in keys(module.secretsmanager) : secret => module.secretsmanager[secret].secret_replica_status_message }
  description = "Messages describing the replication statuses."
}

output "secretsmanager_secret_tags_all" {
  value       = { for secret in keys(module.secretsmanager) : secret => module.secretsmanager[secret].secret_tags_all }
  description = "Map of tags assigned to the resource, including those inherited from the provider default_tags configuration block."
}

output "secretsmanager_secret_policy_ids" {
  value       = { for secret in keys(module.secretsmanager) : secret => module.secretsmanager[secret].secret_policy_id }
  description = "Amazon Resource Name (ARN) of the secret."
}

output "secretsmanager_secret_rotation_ids" {
  value       = { for secret in keys(module.secretsmanager) : secret => module.secretsmanager[secret].secret_rotation_id }
  description = "Amazon Resource Name (ARN) of the secret."
}

output "secretsmanager_secret_rotation_rotation_enabled" {
  value       = { for secret in keys(module.secretsmanager) : secret => module.secretsmanager[secret].secret_rotation_rotation_enabled }
  description = "Specifies whether automatic rotation is enabled for this secret."
}

output "secretsmanager_secret_version_arns" {
  value       = { for secret in keys(module.secretsmanager) : secret => module.secretsmanager[secret].secret_version_arn }
  description = "The ARN of the secret."
  sensitive   = true
}

output "secretsmanager_secret_version_has_secret_string_wos" {
  value       = { for secret in keys(module.secretsmanager) : secret => module.secretsmanager[secret].secret_version_has_secret_string_wo }
  description = "Whether a write-only secret string value is set."
  sensitive   = true
}

output "secretsmanager_secret_version_secret_arns" {
  value       = { for secret in keys(module.secretsmanager) : secret => module.secretsmanager[secret].secret_version_secret_arn }
  description = "ARN of the secret."
  sensitive   = true
}

output "secretsmanager_secret_version_ids" {
  value       = { for secret in keys(module.secretsmanager) : secret => module.secretsmanager[secret].secret_version_id }
  description = "A pipe delimited combination of secret ID and version ID."
  sensitive   = true
}

output "secretsmanager_secret_version_version_ids" {
  value       = { for secret in keys(module.secretsmanager) : secret => module.secretsmanager[secret].secret_version_version_id }
  description = "The unique identifier of the version of the secret."
  sensitive   = true
}

output "secretsmanager_random_passwords" {
  value       = { for password in keys(module.secretsmanager) : password => module.secretsmanager[password].random_passwords }
  description = "Random password."
  sensitive   = true
}
