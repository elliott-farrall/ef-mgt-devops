data "tfe_github_app_installation" "this" {
  name = var.github_app_installation
}

data "google_project" "landing" {
}
