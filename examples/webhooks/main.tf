# tflint-ignore: terraform_required_version
module "example_repository" {
  source = "../.."

  name        = "terraform-github-repository-webhooks-example"
  description = "Example repository with webhooks managed by Terraform"
  visibility  = "private"

  archive_on_destroy = false
}

module "example" {
  source = "../../modules/webhooks"

  repository = module.example_repository.name

  webhooks = {
    "jira-push" = {
      url    = "https://example.atlassian.net/webhook"
      events = ["push"]
    }

    "jira-development" = {
      url    = "https://example.atlassian.net/webhook"
      events = ["issue_comment", "pull_request", "pull_request_review_comment", "push"]
    }

    "ci" = {
      url          = "https://ci.example.com/github"
      events       = ["pull_request"]
      content_type = "form"
    }
  }
}
