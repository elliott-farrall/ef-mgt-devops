# Project-level IAM for the TFC SA — needed for child workspaces to manage
# project-level IAM (e.g. firebasehosting.admin on the deploy SA) via tfe_variable
# and project services.
resource "google_project_iam_member" "tfc_sa_iam_admin" {
  for_each = local.deployments

  project = google_project.this[each.key].project_id
  role    = "roles/iam.serviceAccountAdmin"
  member  = "serviceAccount:${each.value.gcp_service_account_email}"

  depends_on = [google_project.this]
}

resource "google_project_iam_member" "tfc_sa_project_iam_admin" {
  for_each = local.deployments

  project = google_project.this[each.key].project_id
  role    = "roles/resourcemanager.projectIamAdmin"
  member  = "serviceAccount:${each.value.gcp_service_account_email}"

  depends_on = [google_project.this]
}
