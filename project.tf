locals {
  projects = {

    "december-project" = {
      name          = "alakh-nonprod"
      environment   = "nonprod"
      budget_amount = 2000
      apis = [
        "compute.googleapis.com",
        "storage.googleapis.com",
      ]
    }

  }
}