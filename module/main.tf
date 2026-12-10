module "secret" {
  source = "../resources/secret"

  region                         = lookup(var.secret, "region", null)
  description                    = lookup(var.secret, "description", null)
  force_overwrite_replica_secret = lookup(var.secret, "force_overwrite_replica_secret", null)
  kms_key_id                     = lookup(var.secret, "kms_key_id", null)
  name_prefix                    = lookup(var.secret, "name_prefix", null)
  name                           = lookup(var.secret, "name", null)
  policy                         = var.secret_policy == null ? lookup(var.secret, "policy", null) : null
  recovery_window_in_days        = lookup(var.secret, "recovery_window_in_days", null)
  replica                        = lookup(var.secret, "replica", null)
  type                           = lookup(var.secret, "type", null)

  tags = lookup(var.secret, "tags", null)
}

module "secret_policy" {
  source = "../resources/secret_policy"

  count = var.secret_policy != null ? 1 : 0

  region     = try(var.secret_policy.region, null) != null ? var.secret_policy.region : module.secret.region
  secret_arn = module.secret.arn

  policy              = var.secret_policy.policy
  block_public_policy = lookup(var.secret_policy, "block_public_policy", null)
}

module "secret_rotation" {
  source = "../resources/secret_rotation"

  count = var.secret_rotation != null ? 1 : 0

  region                            = try(var.secret_rotation.region, null) != null ? var.secret_rotation.region : module.secret.region
  external_secret_rotation_metadata = lookup(var.secret_rotation, "external_secret_rotation_metadata", null)
  external_secret_rotation_role_arn = lookup(var.secret_rotation, "external_secret_rotation_role_arn", null)
  rotate_immediately                = lookup(var.secret_rotation, "rotate_immediately", null)
  rotation_lambda_arn               = lookup(var.secret_rotation, "rotation_lambda_arn", null)
  rotation_rules                    = var.secret_rotation.rotation_rules
  secret_id                         = module.secret.id

  depends_on = [module.secret_policy, module.secret_version]
}

module "secret_version" {
  source = "../resources/secret_version"

  count = var.secret_version != null ? 1 : 0

  region                   = try(var.secret_version.region, null) != null ? var.secret_version.region : module.secret.region
  secret_binary            = lookup(var.secret_version, "secret_binary", null)
  secret_id                = module.secret.id
  secret_string            = lookup(var.secret_version, "secret_string", null)
  secret_string_wo         = lookup(var.secret_version, "secret_string_wo", null)
  secret_string_wo_version = lookup(var.secret_version, "secret_string_wo_version", null)
  version_stages           = lookup(var.secret_version, "version_stages", null)
}

module "random_password" {
  source = "../resources/random_password"

  for_each = var.random_passwords

  region                     = lookup(each.value, "region", null)
  exclude_characters         = lookup(each.value, "exclude_characters", null)
  exclude_lowercase          = lookup(each.value, "exclude_lowercase", null)
  exclude_numbers            = lookup(each.value, "exclude_numbers", null)
  exclude_punctuation        = lookup(each.value, "exclude_punctuation", null)
  exclude_uppercase          = lookup(each.value, "exclude_uppercase", null)
  include_space              = lookup(each.value, "include_space", null)
  password_length            = lookup(each.value, "password_length", null)
  require_each_included_type = lookup(each.value, "require_each_included_type", null)
}
