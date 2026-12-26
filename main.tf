variable "departments" {
  type    = set(string)
  default = ["finance", "hr", "it", "operations"]
}

resource "azuread_group" "department" {
  for_each = var.departments

  display_name            = "lab-dept-${each.value}"
  description             = "Lab group managed by Terraform"
  security_enabled        = true
  prevent_duplicate_names = true
}