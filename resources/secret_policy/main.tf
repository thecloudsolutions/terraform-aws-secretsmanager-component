resource "aws_secretsmanager_secret_policy" "this" {
  region              = var.region
  policy              = var.policy
  secret_arn          = var.secret_arn
  block_public_policy = var.block_public_policy
}
