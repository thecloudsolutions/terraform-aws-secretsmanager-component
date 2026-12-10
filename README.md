<!-- markdownlint-disable -->
[![Release](https://img.shields.io/github/v/release/thecloudsolutions/terraform-aws-secretsmanager-component?style=for-the-badge&color=6150E8)](https://github.com/thecloudsolutions/terraform-aws-secretsmanager-component/releases)
[![Commit](https://img.shields.io/github/last-commit/thecloudsolutions/terraform-aws-secretsmanager-component?style=for-the-badge&color=FF9800)](https://github.com/thecloudsolutions/terraform-aws-secretsmanager-component/commits)
[![Issues](https://img.shields.io/github/issues/thecloudsolutions/terraform-aws-secretsmanager-component?style=for-the-badge&color=BB019E)](https://github.com/thecloudsolutions/terraform-aws-secretsmanager-component/issues)
[![Terraform](https://img.shields.io/badge/IaC-Terraform-009FD2?style=for-the-badge)](#requirements)
[![License](https://img.shields.io/github/license/thecloudsolutions/terraform-aws-secretsmanager-component?style=for-the-badge&color=3FB950)](https://github.com/thecloudsolutions/terraform-aws-secretsmanager-component/blob/main/LICENSE)

# terraform-aws-secretsmanager-component

[![Cloud Solutions Banner][banner]](https://thecloudsolutions.com/)

[![Sponsor Us](https://img.shields.io/badge/sponsor_us-FF9800?style=for-the-badge)](https://github.com/sponsors/thecloudsolutions)
[![Hire Us](https://img.shields.io/badge/hire_us-009FD2?style=for-the-badge)](https://thecloudsolutions.com/contact-us)
[![Maintained By](https://img.shields.io/badge/maintained_by-Cloud_Solutions-6150E8?style=for-the-badge)](https://thecloudsolutions.com/)

## Description

Terraform component that creates and manages AWS Secrets Manager secrets, versions, rotation configuration, and resource-based policies. Supports cross-Region replication, configurable rotation schedules, managed external secrets, write-only secret values, and random password generation.

## Variable Naming

In all Cloud Solutions **components** and **modules**, we intentionally use the _map suffix for input variables that accept map(object(...)).

For example:
```hcl
variable "secretsmanager_map" {
  type        = map(object({ ... }))
  description = "Keyed collection of secretsmanager definitions"
}
```
⚠️ This is a deliberate deviation from [Terraform Style Guide](https://developer.hashicorp.com/terraform/language/syntax/style).

We fully acknowledge that this naming convention does not follow the Terraform style guide, which recommends naming variables based on what they represent, not how they're implemented. We understand this, and want to emphasize:

1. This is a deliberate, informed decision, not an oversight.
2. Our primary goal is clarity and consistency for developers using our modules.
3. The intent is to give users immediate understanding of what kind of structure they're supplying.

### ✅ Why we made this decision (for our components and modules only)

This convention exists only within our components and modules structure. Here's why it works well for us:

1. Instant clarity for users - The _map suffix immediately signals that the variable supports multiple instances, each keyed by name. This avoids confusion around whether a variable is singular or plural.
2. Uniformity across all resources - Instead of struggling with awkward plurals (like kmses, rdses, vpcs, cloudfronts, account_managements) or inconsistent suffixes (_configs, _definitions, etc.), we use one simple, predictable pattern.
3. Avoids naming collisions - The _map suffix never conflicts with native Terraform or AWS resource types.
4. Future-proof for contributors - When contributors see _map, they can safely assume the structure is a map(object(...)) without checking variables.tf.

### 🙌 What this means for contributors

If you're contributing to Cloud Solutions components or modules, please:

1. Use the _map suffix when introducing a new map(object(...)) variable.
2. Follow the naming pattern consistently: rds_map, vpc_map, cloudfront_map, etc.
3. Don't apply this convention to Terraform projects outside components or modules - it's a local convention, not a global best practice.

If you have strong opinions or ideas for evolving this standard, you're welcome to open a discussion.

## Usage

```hcl
module "terraform-aws-secretsmanager-component" {
  source = "git::https://github.com/thecloudsolutions/terraform-aws-secretsmanager-component.git"
  # Cloud Solutions recommends to pin every module to a specific version
  # ?ref=x.x.x

  # Required variables
  secretsmanager_map = {
    key = <value>
  }
}
```

> [!IMPORTANT]
> In our examples we don't pin modules to specific versions to keep the documentation aligned with the latest releases.
> However, for your own projects, we recommend to pin each module to the exact version you're using. This approach helps maintain the stability of your infrastructure.
> Additionally, adopting a structured process for version updates will help prevent unexpected changes.

## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.15.8 |
| <a name="requirement_aws"></a> [aws](#requirement\_aws) | >= 6.60.0 |

## Modules

| Name | Source | Version |
|------|--------|---------|
| <a name="module_secretsmanager"></a> [secretsmanager](#module\_secretsmanager) | ./module | n/a |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_secretsmanager_map"></a> [secretsmanager\_map](#input\_secretsmanager\_map) | Keyed collection of secretsmanager definitions | <pre>map(object({<br/>    secret = object({<br/>      region                         = optional(string)<br/>      description                    = optional(string)<br/>      force_overwrite_replica_secret = optional(bool)<br/>      kms_key_id                     = optional(string)<br/>      name                           = optional(string)<br/>      name_prefix                    = optional(string)<br/>      policy                         = optional(string)<br/>      recovery_window_in_days        = optional(number)<br/><br/>      replica = optional(set(object({<br/>        kms_key_id = optional(string)<br/>        region     = string<br/>      })))<br/><br/>      type = optional(string)<br/>      tags = optional(map(string))<br/>    })<br/><br/>    secret_policy = optional(object({<br/>      region              = optional(string)<br/>      policy              = string<br/>      block_public_policy = optional(bool)<br/>    }))<br/><br/>    secret_rotation = optional(object({<br/>      region                            = optional(string)<br/>      external_secret_rotation_role_arn = optional(string)<br/>      rotate_immediately                = optional(bool)<br/>      rotation_lambda_arn               = optional(string)<br/><br/>      external_secret_rotation_metadata = optional(list(object({<br/>        key   = string<br/>        value = string<br/>      })), [])<br/><br/>      rotation_rules = object({<br/>        automatically_after_days = optional(number)<br/>        duration                 = optional(string)<br/>        schedule_expression      = optional(string)<br/>      })<br/>    }))<br/><br/>    secret_version = optional(object({<br/>      region                   = optional(string)<br/>      secret_binary            = optional(string)<br/>      secret_string            = optional(string)<br/>      secret_string_wo         = optional(string)<br/>      secret_string_wo_version = optional(number)<br/>      version_stages           = optional(set(string))<br/>    }))<br/><br/>    random_passwords = optional(map(object({<br/>      region                     = optional(string)<br/>      exclude_characters         = optional(string)<br/>      exclude_lowercase          = optional(bool)<br/>      exclude_numbers            = optional(bool)<br/>      exclude_punctuation        = optional(bool)<br/>      exclude_uppercase          = optional(bool)<br/>      include_space              = optional(bool)<br/>      password_length            = optional(number)<br/>      require_each_included_type = optional(bool)<br/>    })), {})<br/>  }))</pre> | n/a | yes |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_secretsmanager_secret_ids"></a> [secretsmanager\_secret\_ids](#output\_secretsmanager\_secret\_ids) | ARN of the secret. |
| <a name="output_secretsmanager_secret_arns"></a> [secretsmanager\_secret\_arns](#output\_secretsmanager\_secret\_arns) | ARN of the secret. |
| <a name="output_secretsmanager_secret_names"></a> [secretsmanager\_secret\_names](#output\_secretsmanager\_secret\_names) | Names of the secrets. |
| <a name="output_secretsmanager_secret_regions"></a> [secretsmanager\_secret\_regions](#output\_secretsmanager\_secret\_regions) | Regions where the secrets are managed. |
| <a name="output_secretsmanager_secret_replicas"></a> [secretsmanager\_secret\_replicas](#output\_secretsmanager\_secret\_replicas) | Replica Regions, KMS key IDs, last accessed dates, statuses, and status messages. |
| <a name="output_secretsmanager_secret_replica_last_accessed_dates"></a> [secretsmanager\_secret\_replica\_last\_accessed\_dates](#output\_secretsmanager\_secret\_replica\_last\_accessed\_dates) | Dates when the secrets were last accessed in the replica Regions. |
| <a name="output_secretsmanager_secret_replica_statuses"></a> [secretsmanager\_secret\_replica\_statuses](#output\_secretsmanager\_secret\_replica\_statuses) | Replication statuses: InProgress, Failed, or InSync. |
| <a name="output_secretsmanager_secret_replica_status_messages"></a> [secretsmanager\_secret\_replica\_status\_messages](#output\_secretsmanager\_secret\_replica\_status\_messages) | Messages describing the replication statuses. |
| <a name="output_secretsmanager_secret_tags_all"></a> [secretsmanager\_secret\_tags\_all](#output\_secretsmanager\_secret\_tags\_all) | Map of tags assigned to the resource, including those inherited from the provider default\_tags configuration block. |
| <a name="output_secretsmanager_secret_policy_ids"></a> [secretsmanager\_secret\_policy\_ids](#output\_secretsmanager\_secret\_policy\_ids) | Amazon Resource Name (ARN) of the secret. |
| <a name="output_secretsmanager_secret_rotation_ids"></a> [secretsmanager\_secret\_rotation\_ids](#output\_secretsmanager\_secret\_rotation\_ids) | Amazon Resource Name (ARN) of the secret. |
| <a name="output_secretsmanager_secret_rotation_rotation_enabled"></a> [secretsmanager\_secret\_rotation\_rotation\_enabled](#output\_secretsmanager\_secret\_rotation\_rotation\_enabled) | Specifies whether automatic rotation is enabled for this secret. |
| <a name="output_secretsmanager_secret_version_arns"></a> [secretsmanager\_secret\_version\_arns](#output\_secretsmanager\_secret\_version\_arns) | The ARN of the secret. |
| <a name="output_secretsmanager_secret_version_has_secret_string_wos"></a> [secretsmanager\_secret\_version\_has\_secret\_string\_wos](#output\_secretsmanager\_secret\_version\_has\_secret\_string\_wos) | Whether a write-only secret string value is set. |
| <a name="output_secretsmanager_secret_version_secret_arns"></a> [secretsmanager\_secret\_version\_secret\_arns](#output\_secretsmanager\_secret\_version\_secret\_arns) | ARN of the secret. |
| <a name="output_secretsmanager_secret_version_ids"></a> [secretsmanager\_secret\_version\_ids](#output\_secretsmanager\_secret\_version\_ids) | A pipe delimited combination of secret ID and version ID. |
| <a name="output_secretsmanager_secret_version_version_ids"></a> [secretsmanager\_secret\_version\_version\_ids](#output\_secretsmanager\_secret\_version\_version\_ids) | The unique identifier of the version of the secret. |
| <a name="output_secretsmanager_random_passwords"></a> [secretsmanager\_random\_passwords](#output\_secretsmanager\_random\_passwords) | Random password. |

## Quick Start

The project is under active development, and we welcome all contributors! 🎉
  
Before you start, please review our [Contributor Guidelines](https://github.com/thecloudsolutions/.github/blob/main/CONTRIBUTING.md) to understand the expectations and processes.
  
Follow these steps to get started:
  
---
  
### 1. **Fork the Repository**
- Click the **"Fork"** button on the repository's GitHub page to create a copy under your GitHub account.

> [!TIP]
> If you're new to GitHub, check out the [GitHub Docs](https://docs.github.com/en/get-started) to familiarize yourself with key concepts like forking, branching, and pull requests.
  
### 2. **Clone the Fork**
- Clone your fork to your local machine using:
  ```bash
  git clone https://github.com/<your-username>/<repository-name>.git
  ```
  
### 3. **Create a Branch**
- Create a new branch for your contribution:
  ```bash
  git checkout -b your-feature-name
  ```
  
### 4. **Make Changes**
- Implement your changes in the codebase.
- Ensure you follow the project's style guide and standards.
  
> [!WARNING]
> Always adhere to the project's coding standards and best practices outlined in the [CONTRIBUTING.md](https://github.com/thecloudsolutions/.github/blob/main/CONTRIBUTING.md) file.
    
### 5. **Test Your Changes**
- Run tests to verify your changes locally.
- Follow any project-specific testing instructions.
    
### 6. **Commit Your Changes**
- Stage and commit your changes with a clear and concise message:
  ```bash
  git add .
  git commit -m "Add description of the change"
  ```

> [!NOTE]
> Use meaningful commit messages in the present tense (e.g., "Add feature X" instead of "Added feature X").
  
### 7. **Push Your Branch**
- Push your branch to your fork:
  ```bash
  git push origin your-feature-name
  ```
    
### 8. **Open a Pull Request (PR)**
- Navigate to the original repository and click the **"New Pull Request"** button.
- Select your branch and submit your PR following the [Pull Request template](https://github.com/thecloudsolutions/.github/blob/main/.github/PULL_REQUEST_TEMPLATE/pull_request_template.md).
- Use keywords like `Closes #123` to link your PR to a related issue.
  
### **🎉 Congratulations, you’ve made your first contribution! 🎉**  
We appreciate your effort and look forward to reviewing your work.

## About Us

**Cloud Solutions: Innovating Open Source for AWS & DevOps**

Cloud Solutions creates and maintains free, open-source tools to help startups thrive in the AWS Cloud and DevOps space. Our mission is to make advanced technology accessible to businesses of all sizes.

With years of experience and a commitment to innovation, we design solutions that simplify workflows, encourage collaboration, and drive growth - removing cost barriers along the way. Every contribution brings us closer to a future where technology empowers all.

Your support makes everything we do possible.

Thank you for being part of our journey to empower innovation and build a stronger Open Source future!

## Contributing

The project is under active development, and we welcome all contributors! 🎉 

Before you start, please review our [Contributor Guidelines](CONTRIBUTING.md) to understand the expectations and processes.

## Blog

Link to our [blog](https://thecloudsolutions.com/blog), where you can explore in-depth articles. Gain valuable insights and expert analysis on AWS cloud solution strategies and trends.

## License

The project is 100% Open Source and licensed under the [APACHE2](LICENSE).

## Trademarks

All other trademarks referenced herein are the property of their respective owners.

## Copyrights

Copyright © 2020-2026 [Cloud Solutions](https://thecloudsolutions.com)

[banner]: https://github.com/thecloudsolutions/.github/blob/main/profile/banner.png