resource "aws_secretsmanager_secret_rotation" "this" {
  region                            = var.region
  external_secret_rotation_role_arn = var.external_secret_rotation_role_arn
  rotate_immediately                = var.rotate_immediately
  rotation_lambda_arn               = var.rotation_lambda_arn

  dynamic "external_secret_rotation_metadata" {
    for_each = var.external_secret_rotation_metadata != null ? var.external_secret_rotation_metadata : []

    content {
      key   = external_secret_rotation_metadata.value.key
      value = external_secret_rotation_metadata.value.value
    }
  }

  rotation_rules {
    automatically_after_days = lookup(var.rotation_rules, "automatically_after_days", null)
    duration                 = lookup(var.rotation_rules, "duration", null)
    schedule_expression      = lookup(var.rotation_rules, "schedule_expression", null)
  }

  secret_id = var.secret_id
}
