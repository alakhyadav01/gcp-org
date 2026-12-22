output "project_ids" {
  description = "Project key => project ID"
  value       = { for k, p in google_project.lab : k => p.project_id }
}

output "project_numbers" {
  description = "Project key => project number"
  value       = { for k, p in google_project.lab : k => p.number }
}

output "enabled_apis" {
  description = "Project key => APIs enabled by Terraform"
  value = {
    for k in keys(local.projects) : k => sort([
      for a in local.project_apis : a.api if a.project == k
    ])
  }
}