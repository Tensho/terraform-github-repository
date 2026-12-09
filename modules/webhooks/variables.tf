variable "repository" {
  description = "Repository name to manage webhooks in."
  type        = string
}

variable "webhooks" {
  description = "Caller-chosen webhook names mapped to their payload URL, events, whether the webhook is active (`true` by default), payload content type, `json` (default) or `form`, whether to skip TLS verification (`false` by default), and an optional secret. The whole map is sensitive, because it carries secrets."
  type = map(object({
    url          = string
    events       = set(string)
    active       = optional(bool, true)
    content_type = optional(string, "json")
    insecure_ssl = optional(bool, false)
    secret       = optional(string)
  }))
  default   = {}
  sensitive = true
}
