resource "azurerm_resource_group" "rg" {
  name     = var.rg_name
  location = var.location
}

resource "random_string" "suffix" {
  length  = 4
  upper   = false
  numeric = true
  special = false
}
