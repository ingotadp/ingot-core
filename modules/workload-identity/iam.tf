# Authorise only the specified GitHub repository to impersonate the Service Account
resource "google_service_account_iam_member" "workload_identity_user" {
  service_account_id = google_service_account.main.name
  role               = "roles/iam.workloadIdentityUser"
  member             = "principalSet://iam.googleapis.com/${google_iam_workload_identity_pool.main.name}/attribute.repository/${var.github_org}/${var.github_repo}"
}

# Assign required project-level capabilities to the federated Service Account
resource "google_project_iam_member" "roles" {
  for_each = toset(var.roles)

  project = var.project_id
  role    = each.value
  member  = "serviceAccount:${google_service_account.main.email}"
}

locals {
  spoke_role_bindings = flatten([
    for repo, cfg in var.spoke_runners : [
      for role in cfg.roles : {
        key  = "${repo}-${role}"
        repo = repo
        role = role
      }
    ]
  ])
}

# Authorise each spoke GitHub repository strictly to impersonate its own Service Account
resource "google_service_account_iam_member" "spoke_workload_identity_user" {
  for_each = var.spoke_runners

  service_account_id = google_service_account.spoke_runners[each.key].name
  role               = "roles/iam.workloadIdentityUser"
  member             = "principalSet://iam.googleapis.com/${google_iam_workload_identity_pool.main.name}/attribute.repository/${var.github_org}/${each.key}"
}

# Assign least-privilege project-level roles to each spoke Service Account
resource "google_project_iam_member" "spoke_roles" {
  for_each = { for binding in local.spoke_role_bindings : binding.key => binding }

  project = var.project_id
  role    = each.value.role
  member  = "serviceAccount:${google_service_account.spoke_runners[each.value.repo].email}"
}
