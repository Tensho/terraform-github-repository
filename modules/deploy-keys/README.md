# Deploy keys

Manages deploy keys of a repository.

Deploy keys are additive: the module manages only listed keys and ignores the rest. The module takes SSH public keys only, so private keys never touch Terraform. GitHub doesn't allow updating a deploy key in place, so changing its title, key or access recreates it. To manage an existing key, import it first by `<repository>:<id>`.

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
| [github_repository_deploy_key.default](https://registry.terraform.io/providers/integrations/github/latest/docs/resources/repository_deploy_key) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_deploy_keys"></a> [deploy\_keys](#input\_deploy\_keys) | Deploy key titles mapped to their SSH public key and whether the key grants read-only access (`true` by default) or read and write access. Pass public keys only, private keys never belong in Terraform. | <pre>map(object({<br/>    key       = string<br/>    read_only = optional(bool, true)<br/>  }))</pre> | `{}` | no |
| <a name="input_repository"></a> [repository](#input\_repository) | Repository name to manage deploy keys in. | `string` | n/a | yes |

## Outputs

No outputs.
<!-- END_TF_DOCS -->
