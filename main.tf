locals {
  project_apis = merge([
    for k, p in local.projects : {
      for api in distinct(p.apis) :
      "${k}|${api}" => { project = k, api = api }
    }
  ]...)
}



resource "google_project" "lab" {
  for_each = local.projects

  name            = each.value.name
  project_id      = each.key
  org_id          = try(each.value.folder_id, null) == null ? var.org_id : null
  folder_id       = try(each.value.folder_id, null)
  billing_account = var.billing_account
  deletion_policy = "DELETE"

  labels = {
    environment = each.value.environment
    managed_by  = "terraform"
  }
}

# ---------- Enable APIs ----------
resource "google_project_service" "apis" {
  for_each = local.project_apis

  project            = google_project.lab[each.value.project].project_id
  service            = each.value.api
  disable_on_destroy = false
}

# ---------- Budget ----------
resource "google_billing_budget" "lab" {
  for_each = local.projects

  billing_account = var.billing_account
  display_name    = "${google_project.lab[each.key].project_id}-budget"

  budget_filter {
    projects = ["projects/${google_project.lab[each.key].number}"]
  }

  amount {
    specified_amount {
      currency_code = var.budget_currency
      units         = tostring(each.value.budget_amount)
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