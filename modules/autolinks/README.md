# Autolinks

Manages autolink references of a repository.

Autolink references are additive: the module manages only listed references and ignores the rest. To manage an existing reference, import it first by `<repository>/<key_prefix>` or `<repository>/<id>`.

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
| [github_repository_autolink_reference.default](https://registry.terraform.io/providers/integrations/github/latest/docs/resources/repository_autolink_reference) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_autolinks"></a> [autolinks](#input\_autolinks) | Autolink key prefixes mapped to their target URL template, which must contain `<num>`, and whether the reference matches alphanumeric characters (`true` by default) or only numeric ones. | <pre>map(object({<br/>    target_url_template = string<br/>    is_alphanumeric     = optional(bool, true)<br/>  }))</pre> | `{}` | no |
| <a name="input_repository"></a> [repository](#input\_repository) | Repository name to manage autolink references in. | `string` | n/a | yes |

## Outputs

No outputs.
<!-- END_TF_DOCS -->
