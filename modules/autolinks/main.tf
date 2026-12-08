resource "github_repository_autolink_reference" "default" {
  for_each = var.autolinks

  repository          = var.repository
  key_prefix          = each.key
  target_url_template = each.value.target_url_template
  is_alphanumeric     = each.value.is_alphanumeric
}
