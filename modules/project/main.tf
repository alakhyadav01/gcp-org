variable "project_id" { type = string }
variable "name" { type = string }
variable "environment" { type = string }
variable "budget_amount" { type = number }
variable "apis" { type = set(string) }
variable "org_id" { type = string }
variable "billing_account" { type = string }

resource "google_project" "this" {
  project_id      = var.project_id
  name            = var.name
  org_id          = var.org_id
  billing_account = var.billing_account
  deletion_policy = "PREVENT"

  labels = {
    environment = var.environment
    managed_by  = "terraform"
  }
}

resource "google_project_service" "apis" {
  for_each = var.apis

  project            = google_project.this.project_id
  service            = each.value
  disable_on_destroy = false
}

resource "google_billing_budget" "this" {
  billing_account = var.billing_account
  display_name    = "${var.project_id}-budget"

  budget_filter {
    projects = ["projects/${google_project.this.number}"]
  }

  amount {
    specified_amount {
      currency_code = "INR"
      units         = tostring(var.budget_amount)
    }
  }

  threshold_rules {
    threshold_percent = 0.5
  }
  threshold_rules {
    threshold_percent = 0.9
  }
  threshold_rules {
    threshold_percent = 1.0
  }
}

output "project_id" {
  value = google_project.this.project_id
}