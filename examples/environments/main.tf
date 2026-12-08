# tflint-ignore: terraform_required_version
module "example_repository" {
  source = "../.."

  name        = "terraform-github-repository-environments-example"
  description = "Example repository with deployment environments managed by Terraform"
  visibility  = "public"

  archive_on_destroy = false
}

module "example" {
  source = "../../modules/environments"

  repository = module.example_repository.name

  environments = {
    "staging" = {
      deployment_branch_policy = {
        protected_branches     = true
        custom_branch_policies = false
      }

      variables = {
        "DEPLOY_URL" = "https://staging.example.com"
      }
    }

    "production" = {
      wait_timer          = 10
      can_admins_bypass   = false
      prevent_self_review = true

      deployment_branch_policy = {
        protected_branches     = false
        custom_branch_policies = true
      }

      branch_patterns = ["main"]
      tag_patterns    = ["v*"]

      variables = {
        "DEPLOY_URL" = "https://example.com"
      }
    }
  }
}
