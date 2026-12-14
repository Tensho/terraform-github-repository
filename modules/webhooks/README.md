# Webhooks

Manages webhooks of a repository.

Webhooks are additive: the module manages only listed webhooks and ignores the rest. Webhooks are keyed by a caller-chosen name, so several webhooks can share the same URL. To manage an existing webhook, import it first by `<repository>/<id>`.

The webhook secret lands in the Terraform state in plain text, because the provider has no write-only attribute for it.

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
| [github_repository_webhook.default](https://registry.terraform.io/providers/integrations/github/latest/docs/resources/repository_webhook) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_repository"></a> [repository](#input\_repository) | Repository name to manage webhooks in. | `string` | n/a | yes |
| <a name="input_webhooks"></a> [webhooks](#input\_webhooks) | Caller-chosen webhook names mapped to their payload URL, events, whether the webhook is active (`true` by default), payload content type, `json` (default) or `form`, whether to skip TLS verification (`false` by default), and an optional secret. The whole map is sensitive, because it carries secrets. | <pre>map(object({<br/>    url          = string<br/>    events       = set(string)<br/>    active       = optional(bool, true)<br/>    content_type = optional(string, "json")<br/>    insecure_ssl = optional(bool, false)<br/>    secret       = optional(string)<br/>  }))</pre> | `{}` | no |

## Outputs

No outputs.
<!-- END_TF_DOCS -->
