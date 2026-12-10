# TODO: output "arn" currently not supported by terraform

#output "arn" {
#  value       = aws_secretsmanager_secret_rotation.this.arn
#  description = "Amazon Resource Name (ARN) of the secret."
#}

output "id" {
  value       = aws_secretsmanager_secret_rotation.this.id
  description = "Amazon Resource Name (ARN) of the secret."
}

output "rotation_enabled" {
  value       = aws_secretsmanager_secret_rotation.this.rotation_enabled
  description = "Specifies whether automatic rotation is enabled for this secret."
}
