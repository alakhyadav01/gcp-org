# ---------- Edit this part ----------
locals {
  deny_policies = {

    "block-project-delete" = {
      scope       = "organizations/276565985476"
      description = "Only Alakh can delete projects"
      denied_permissions = [
        "cloudresourcemanager.googleapis.com/projects.delete",
      ]
      denied_principals = [
        "principalSet://goog/public:all", # everyone
      ]
      exception_principals = [
        "principal://goog/subject/stuu.alakh@gmail.com",
        "principal://goog/subject/rraghuwanshi3096aws@gmail.com", # exception
        "principal://iam.googleapis.com/projects/-/serviceAccounts/tf-gcp-org@project-4fed556e-5f98-4d7f-87b.iam.gserviceaccount.com",

      ]
    }

    "block-sa-key-create" = {
      scope       = "organizations/276565985476"
      description = ""
      denied_permissions = [
        "iam.googleapis.com/serviceAccountKeys.create",
      ]
      denied_principals = [
        "principalSet://goog/public:all",
      ]
      exception_principals = [
        "principal://goog/subject/stuu.alakh@gmail.com",
        "principal://goog/subject/rraghuwanshi3096aws@gmail.com",
      ]
    }

  }
}

# ---------- No changes needed below ----------
resource "google_iam_deny_policy" "this" {
  for_each = local.deny_policies

  name         = each.key
  parent       = urlencode("cloudresourcemanager.googleapis.com/${each.value.scope}")
  display_name = each.key

  rules {
    description = each.value.description

    deny_rule {
      denied_principals    = each.value.denied_principals
      exception_principals = each.value.exception_principals
      denied_permissions   = each.value.denied_permissions
    }
  }
}