# Variables

Manages repository-level Actions variables of a repository.

Variables are additive: the module manages only listed variables and ignores the rest. To manage an existing variable, import it first by `<repository>:<variable_name>`. The module doesn't manage Actions secrets, because their values would land in the Terraform state.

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
| [github_actions_variable.default](https://registry.terraform.io/providers/integrations/github/latest/docs/resources/actions_variable) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_repository"></a> [repository](#input\_repository) | Repository name to manage Actions variables in. | `string` | n/a | yes |
| <a name="input_variables"></a> [variables](#input\_variables) | Actions variable names mapped to their values. | `map(string)` | `{}` | no |

## Outputs

No outputs.
<!-- END_TF_DOCS -->
