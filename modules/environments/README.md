# Environments

Manages deployment environments of a repository, their deployment branch and tag policies, and environment-scoped Actions variables.

Environments are additive: the module manages only listed environments and ignores the rest. The module doesn't manage environment secrets, because their values would land in the Terraform state.

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
| ---- | ------- |
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.7.0 |
| <a name="requirement_github"></a> [github](#requirement\_github) | ~> 6.13 |

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_github"></a> [github](#provider\_github) | ~> 6.13 |

## Modules

No modules.

## Resources

| Name | Type |
| ---- | ---- |
| [github_actions_environment_variable.default](https://registry.terraform.io/providers/integrations/github/latest/docs/resources/actions_environment_variable) | resource |
| [github_repository_environment.default](https://registry.terraform.io/providers/integrations/github/latest/docs/resources/repository_environment) | resource |
| [github_repository_environment_deployment_policy.default](https://registry.terraform.io/providers/integrations/github/latest/docs/resources/repository_environment_deployment_policy) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_environments"></a> [environments](#input\_environments) | Environment names mapped to their protection rules, deployment branch and tag patterns, and Actions variables. Reviewers are user and team IDs. Branch and tag patterns apply only when `deployment_branch_policy.custom_branch_policies` is `true`. | <pre>map(object({<br/>    wait_timer          = optional(number)<br/>    can_admins_bypass   = optional(bool)<br/>    prevent_self_review = optional(bool)<br/><br/>    reviewers = optional(object({<br/>      users = optional(set(number))<br/>      teams = optional(set(number))<br/>    }))<br/><br/>    deployment_branch_policy = optional(object({<br/>      protected_branches     = bool<br/>      custom_branch_policies = bool<br/>    }))<br/><br/>    branch_patterns = optional(set(string), [])<br/>    tag_patterns    = optional(set(string), [])<br/>    variables       = optional(map(string), {})<br/>  }))</pre> | `{}` | no |
| <a name="input_repository"></a> [repository](#input\_repository) | Repository name to manage deployment environments in. | `string` | n/a | yes |

## Outputs

No outputs.
<!-- END_TF_DOCS -->
