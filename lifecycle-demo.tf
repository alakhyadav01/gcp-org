locals {
  project = {
    "rahul-lifecycle-demo-2027" = {
      name          = "rahul-lifecycle-demo"
      environment   = "nonprod"
      budget_amount = 200

      apis = [
        "compute.googleapis.com",
        "storage.googleapis.com",
      ]
    }
  }
}