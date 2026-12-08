variable "repository" {
  description = "Repository name to manage autolink references in."
  type        = string
}

variable "autolinks" {
  description = "Autolink key prefixes mapped to their target URL template, which must contain `<num>`, and whether the reference matches alphanumeric characters (`true` by default) or only numeric ones."
  type = map(object({
    target_url_template = string
    is_alphanumeric     = optional(bool, true)
  }))
  default = {}
}
