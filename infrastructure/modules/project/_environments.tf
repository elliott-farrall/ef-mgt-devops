# GitHub deployment environments for child repos — created as code so that
# production deploys are gated by required reviewers without manual setup.
resource "github_repository_environment" "production" {
  repository  = module.repository.repo
  environment = "production"

  deployment_branch_policy {
    protected_branches     = true
    custom_branch_policies = false
  }
}
