# Project-level IAM for the TFC SA — the roles child workspaces need to apply
# their own configuration: manage project IAM, manage service accounts, and
# create/configure Firebase Hosting sites.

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

resource "google_project_iam_member" "tfc_sa_firebasehosting" {
  for_each = local.deployments

  project = google_project.this[each.key].project_id
  role    = "roles/firebasehosting.admin"
  member  = "serviceAccount:${each.value.gcp_service_account_email}"

  depends_on = [google_project.this]
}

resource "google_project_iam_member" "tfc_sa_firebase" {
  for_each = local.deployments

  project = google_project.this[each.key].project_id
  role    = "roles/firebase.admin"
  member  = "serviceAccount:${each.value.gcp_service_account_email}"

  depends_on = [google_project.this]
}
