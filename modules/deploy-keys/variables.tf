variable "repository" {
  description = "Repository name to manage deploy keys in."
  type        = string
}

variable "deploy_keys" {
  description = "Deploy key titles mapped to their SSH public key and whether the key grants read-only access (`true` by default) or read and write access. Pass public keys only, private keys never belong in Terraform."
  type = map(object({
    key       = string
    read_only = optional(bool, true)
  }))
  default = {}
}
