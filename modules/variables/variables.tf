variable "repository" {
  description = "Repository name to manage Actions variables in."
  type        = string
}

variable "variables" {
  description = "Actions variable names mapped to their values."
  type        = map(string)
  default     = {}
}
