# tflint-ignore: terraform_required_version
module "example_repository" {
  source = "../.."

  name        = "terraform-github-repository-autolinks-example"
  description = "Example repository with autolink references managed by Terraform"
  visibility  = "private"

  archive_on_destroy = false
}

module "example" {
  source = "../../modules/autolinks"

  repository = module.example_repository.name

  autolinks = {
    "JIRA-" = {
      target_url_template = "https://example.atlassian.net/browse/JIRA-<num>"
    }

    "TICKET-" = {
      target_url_template = "https://example.com/tickets/<num>"
      is_alphanumeric     = false
    }
  }
}
