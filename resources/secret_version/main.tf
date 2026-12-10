resource "aws_secretsmanager_secret_version" "this" {
  region                   = var.region
  secret_binary            = var.secret_binary
  secret_id                = var.secret_id
  secret_string            = var.secret_string
  secret_string_wo         = var.secret_string_wo
  secret_string_wo_version = var.secret_string_wo_version
  version_stages           = var.version_stages
}
