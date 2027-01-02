module "test-project-clickops" {
  source = "./modules/project"

  project_id    = "test-project-clickops" # the real ID from the console
  name          = "test-project-clickops"
  environment   = "nonprod"
  budget_amount = 500
  apis = [
    "compute.googleapis.com",
  ]

  org_id          = var.org_id
  billing_account = var.billing_account
}

# Only for importing. Delete after the first apply.
import {
  to = module.test-project-clickops.google_project.this
  id = "test-project-clickops"
}