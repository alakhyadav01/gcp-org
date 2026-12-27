locals {
  projects = {

    "december-project-santa" = {
      name          = "alakh-nonprod"
      environment   = "nonprod"
      budget_amount = 2000
      apis = [
        "compute.googleapis.com",
        "storage.googleapis.com",
      ]
    }
    /*
    "december-project-santa2" = {
      name          = "rahul-nonprod"
      environment   = "nonprod"
      budget_amount = 2000
      apis = [
        "compute.googleapis.com",
        "storage.googleapis.com",
      ]
    }
*/

    "rahul-gnp" = {
      name          = "rahul-gnp"
      environment   = "nonprod"
      budget_amount = 2000
      apis = [
        "bigquery.googleapis.com",
        "logging.googleapis.com",
        "monitoring.googleapis.com",
        "storage.googleapis.com",
      ]
    }

  }
}