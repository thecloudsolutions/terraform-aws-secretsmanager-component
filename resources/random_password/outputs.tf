output "random_password" {
  value       = data.aws_secretsmanager_random_password.this.random_password
  description = "Random password."
  sensitive   = true
}
