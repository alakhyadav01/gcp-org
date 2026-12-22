variable "bootstrap_project" {
  type        = string
  description = "Existing project used as quota project for API calls"
}

variable "billing_account" {
  type        = string
  description = "Billing account ID (XXXXXX-XXXXXX-XXXXXX)"
}

variable "org_id" {
  type        = string
  description = "Organization new projects are created under"
  default     = "276565985476"
}

variable "budget_currency" {
  type        = string
  description = "Must match the billing account currency"
  default     = "INR"
}