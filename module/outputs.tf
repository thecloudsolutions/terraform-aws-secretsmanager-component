output "secret_id" {
  value       = module.secret.id
  description = "ARN of the secret."
}

output "secret_arn" {
  value       = module.secret.arn
  description = "ARN of the secret."
}

output "secret_name" {
  value       = module.secret.name
  description = "Name of the secret."
}

output "secret_region" {
  value       = module.secret.region
  description = "Region where the secret is managed."
}

output "secret_replica" {
  value       = module.secret.replica
  description = "Replica Regions, KMS key IDs, last accessed dates, statuses, and status messages."
}

output "secret_replica_last_accessed_date" {
  value       = module.secret.replica_last_accessed_date
  description = "Dates when the secret was last accessed in the replica Regions."
}

output "secret_replica_status" {
  value       = module.secret.replica_status
  description = "Replication statuses: InProgress, Failed, or InSync."
}

output "secret_replica_status_message" {
  value       = module.secret.replica_status_message
  description = "Messages describing the replication statuses."
}

output "secret_tags_all" {
  value       = module.secret.tags_all
  description = "Map of tags assigned to the resource, including those inherited from the provider default_tags configuration block."
}

output "secret_policy_id" {
  value       = var.secret_policy != null ? module.secret_policy[0].id : null
  description = "Amazon Resource Name (ARN) of the secret."
}

output "secret_rotation_id" {
  value       = var.secret_rotation != null ? module.secret_rotation[0].id : null
  description = "Amazon Resource Name (ARN) of the secret."
}

output "secret_rotation_rotation_enabled" {
  value       = var.secret_rotation != null ? module.secret_rotation[0].rotation_enabled : null
  description = "Specifies whether automatic rotation is enabled for this secret."
}

output "secret_version_arn" {
  value       = var.secret_version != null ? module.secret_version[0].arn : null
  description = "The ARN of the secret."
  sensitive   = true
}

output "secret_version_has_secret_string_wo" {
  value       = var.secret_version != null ? module.secret_version[0].has_secret_string_wo : null
  description = "Whether a write-only secret string value is set."
  sensitive   = true
}

output "secret_version_secret_arn" {
  value       = var.secret_version != null ? module.secret_version[0].secret_arn : null
  description = "ARN of the secret."
  sensitive   = true
}

output "secret_version_id" {
  value       = var.secret_version != null ? module.secret_version[0].id : null
  description = "A pipe delimited combination of secret ID and version ID."
  sensitive   = true
}

output "secret_version_version_id" {
  value       = var.secret_version != null ? module.secret_version[0].version_id : null
  description = "The unique identifier of the version of the secret."
  sensitive   = true
}

output "random_passwords" {
  value       = { for password in keys(module.random_password) : password => module.random_password[password].random_password }
  description = "Random password."
  sensitive   = true
}
