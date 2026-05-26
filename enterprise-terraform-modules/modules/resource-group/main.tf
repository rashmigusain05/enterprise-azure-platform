variable "env" {}
variable "location" { default = "Central India" }

resource "azurerm_resource_group" "rg" {
  name     = "${var.env}-rg"
  location = var.location
}

output "name" {
  value = azurerm_resource_group.rg.name
}