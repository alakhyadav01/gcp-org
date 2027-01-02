module "rahul-lifecycle-demo" {
  source = "./modules/project"

  project_id    = "rahul-lifecycle-demo-2027"
  name          = "rahul-lifecycle-demo"
  environment   = "nonprod"
  budget_amount = 200

  apis = [
    "compute.googleapis.com",
    "storage.googleapis.com",
  ]

  org_id          = var.org_id
  billing_account = var.billing_account
}