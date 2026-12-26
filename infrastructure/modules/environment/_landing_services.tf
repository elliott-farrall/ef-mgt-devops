# Landing-project services required by child workspace runs.
#
# TFC dynamic credentials set the landing project (TFC_GCP_PROJECT_NUMBER)
# as the quota project (x-goog-user-project) on every call made by child
# workspaces. API enablement is therefore checked against the landing
# project too — a child workspace calling e.g. firebasehosting.googleapis.com
# (sites.create) needs the API enabled HERE as well as on its own project.
resource "google_project_service" "landing_firebasehosting" {
  project            = var.landing_project_id
  service            = "firebasehosting.googleapis.com"
  disable_on_destroy = false
}

resource "google_project_service" "landing_firebase" {
  project            = var.landing_project_id
  service            = "firebase.googleapis.com"
  disable_on_destroy = false
}
