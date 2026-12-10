output "arn" {
  value       = aws_secretsmanager_secret_version.this.secret_arn
  description = "ARN of the secret."
}

output "has_secret_string_wo" {
  value       = aws_secretsmanager_secret_version.this.has_secret_string_wo
  description = "Whether a write-only secret string value is set."
}

output "secret_arn" {
  value       = aws_secretsmanager_secret_version.this.secret_arn
  description = "ARN of the secret."
}

output "id" {
  value       = aws_secretsmanager_secret_version.this.id
  description = "A pipe delimited combination of secret ID and version ID."
}

output "version_id" {
  value       = aws_secretsmanager_secret_version.this.version_id
  description = "The unique identifier of the version of the secret."
}
