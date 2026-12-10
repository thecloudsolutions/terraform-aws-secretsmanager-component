output "id" {
  value       = aws_secretsmanager_secret.this.id
  description = "ARN of the secret."
}

output "arn" {
  value       = aws_secretsmanager_secret.this.arn
  description = "ARN of the secret."
}

output "name" {
  value       = aws_secretsmanager_secret.this.name
  description = "Name of the secret."
}

output "region" {
  value       = aws_secretsmanager_secret.this.region
  description = "Region where the secret is managed."
}

output "replica" {
  value       = aws_secretsmanager_secret.this.replica
  description = "Replica Regions, KMS key IDs, last accessed dates, statuses, and status messages."
}

output "replica_last_accessed_date" {
  value       = aws_secretsmanager_secret.this.replica[*].last_accessed_date
  description = "Dates when the secret was last accessed in the replica Regions."
}

output "replica_status" {
  value       = aws_secretsmanager_secret.this.replica[*].status
  description = "Replication statuses: InProgress, Failed, or InSync."
}

output "replica_status_message" {
  value       = aws_secretsmanager_secret.this.replica[*].status_message
  description = "Messages describing the replication statuses."
}

output "tags_all" {
  value       = aws_secretsmanager_secret.this.tags_all
  description = "Map of tags assigned to the resource, including those inherited from the provider default_tags configuration block."
}
