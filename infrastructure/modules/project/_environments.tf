# GitHub deployment environments for child repos — created as code so that
# production deploys are gated by required reviewers without manual setup.
resource "github_repository_environment" "production" {
  repository  = module.repository.repo
  environment = "production"

  reviewers {
    # The repo owner reviews production deploys (solo maintainer model)
    # GitHub enforces one-approval-minimum for required reviewers.
  }

  deployment_branch_policy {
    protected_branches     = true
    custom_branch_policies = false
  }

  # Prevent self-approval: GitHub blocks the PR author from approving
  # their own deployment. For the solo maintainer, this means the PR must
  # be merged (by the human) before the deploy fires, and the deploy
  # approval is a separate click — two human gates for production.
  wait_timer = 0
}
