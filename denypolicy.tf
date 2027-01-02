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

#-------------------------------------------------------------------------------------------------#

resource "google_tags_tag_key" "secret_access" {
  parent     = "organizations/276565985476"
  short_name = "secret-access"
}

resource "google_tags_tag_value" "secret_access" {
  parent      = google_tags_tag_key.secret_access.id
  short_name  = "secret-access"
  description = "restricted"
}

resource "google_tags_tag_binding" "secret1" {
  parent    = "//secretmanager.googleapis.com/projects/268765596199/secrets/secret1"
  tag_value = google_tags_tag_value.secret_access.id
}

resource "google_iam_deny_policy" "restricted_secrets" {
  name         = "deny-restricted-secrets"
  parent       = urlencode("cloudresourcemanager.googleapis.com/projects/268765596199")
  display_name = "deny-restricted-secrets"

  rules {
    deny_rule {
      denied_principals  = ["principalSet://goog/public:all"]
      denied_permissions = ["secretmanager.googleapis.com/versions.access"]

      denial_condition {
        title      = "deny condition"
        expression = "resource.hasTagKey(\"276565985476/secret-access\")"
      }
    }
  }
}

# ---------- Delete these after the first apply ----------
import {
  to = google_tags_tag_key.secret_access
  id = "tagKeys/281479210581807"
}

import {
  to = google_tags_tag_value.secret_access
  id = "tagValues/281478813516950"
}

import {
  to = google_tags_tag_binding.secret1
  id = "tagBindings/%2F%2Fsecretmanager.googleapis.com%2Fprojects%2F268765596199%2Fsecrets%2Fsecret1/tagValues/281478813516950"
}

import {
  to = google_iam_deny_policy.restricted_secrets
  id = "cloudresourcemanager.googleapis.com%2Fprojects%2F268765596199/deny-restricted-secrets"
}