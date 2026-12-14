resource "github_repository_webhook" "default" {
  for_each = nonsensitive(toset(keys(var.webhooks)))

  repository = var.repository
  events     = var.webhooks[each.key].events
  active     = var.webhooks[each.key].active

  configuration {
    url          = var.webhooks[each.key].url
    content_type = var.webhooks[each.key].content_type
    insecure_ssl = var.webhooks[each.key].insecure_ssl
    secret       = var.webhooks[each.key].secret
  }
}
