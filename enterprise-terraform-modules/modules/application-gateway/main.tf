variable "env" {}
variable "resource_group_name" {}
variable "location" {}

resource "azurerm_public_ip" "pip" {
  name                = "${var.env}-appgw-pip"
  location            = var.location
  resource_group_name = var.resource_group_name
  allocation_method   = "Static"
  sku                 = "Standard"
}