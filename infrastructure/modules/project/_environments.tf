# GitHub deployment environments for child repos — created as code so that
# production deploys are gated on a named environment without manual setup.
# The deploy workflow references the "production" environment; GitHub routes
# its approval gate through this resource. Reviewers are intentionally unset:
# the solo-maintainer model relies on the two-gate flow (PR merge review +
# deployment approval) rather than an explicit reviewer list.
resource "github_repository_environment" "production" {
  repository  = module.repository.github_repository.name
  environment = "production"

  deployment_branch_policy {
    protected_branches     = true
    custom_branch_policies = false
  }
}
