locals {
  deployments = {
    for name in var.environments : "ef-${name}-${var.name}" => {
      environment               = name
      tfc_project_id            = var.tfc_project_ids[name]
      folder_id                 = var.folder_ids[name]
      wif_provider              = var.wif_providers[name]
      wif_pool_id               = var.wif_pool_ids[name]
      wif_provider_id           = var.wif_provider_ids[name]
      gcp_service_account_email = var.gcp_service_account_emails[name]
      queue_all_runs            = name == var.environments[0]
    }
  }

  labels = {
    managed_by = "terraform"
    repository = var.repo
  }

  workspace_trigger_patterns = ["infrastructure/**", "environments/**"]

  project_services = { for pair in flatten([
    for key, deployment in local.deployments : [
      for service in local.services : {
        key        = "${key}-${service}"
        deployment = key
        service    = service
      }
    ]
  ]) : pair.key => pair }

  workspace_variables = { for pair in flatten([
    for key, deployment in local.deployments : [
      for variable in [
        { key = "environment", value = deployment.environment, category = "terraform", description = "Environment slot this workspace deploys." },
        { key = "TFC_GCP_PROVIDER_AUTH", value = "true", category = "env", description = "Enables HCP Terraform dynamic credentials for the Google provider in this run." },
        { key = "TFC_GCP_PROJECT_NUMBER", value = split("/", deployment.wif_provider)[4], category = "env", description = "Project number of the landing project hosting the WIF pool (second path segment of the provider resource name) — TFC builds the dynamic-credential audience from it." },
        { key = "TFC_GCP_WORKLOAD_POOL_ID", value = deployment.wif_pool_id, category = "env", description = "WIF pool the dynamic credentials are issued from." },
        { key = "TFC_GCP_WORKLOAD_PROVIDER_ID", value = deployment.wif_provider_id, category = "env", description = "WIF provider the dynamic credentials are issued from." },
        { key = "TFC_GCP_RUN_SERVICE_ACCOUNT_EMAIL", value = deployment.gcp_service_account_email, category = "env", description = "Service account this run impersonates after workload identity token exchange." },
      ] : { key = "${key}-${variable.key}", workspace = key, variable = variable }
    ]
  ]) : pair.key => pair }

  trigger_pairs = {
    for i in range(1, length(var.environments)) : "ef-${var.environments[i]}-${var.name}" => "ef-${var.environments[i - 1]}-${var.name}"
  }

  services = [for service in var.services : "${service}.googleapis.com"]

  status_checks = ["CI"]
}
