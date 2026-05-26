variable "env" {}
variable "resource_group_name" {}
variable "location" {}
variable "subnet_id" {}

resource "azurerm_service_plan" "plan" {
  name                = "${var.env}-asp"
  location            = var.location
  resource_group_name = var.resource_group_name
  os_type             = "Linux"
  sku_name            = "P1v3"
}

resource "azurerm_linux_web_app" "app" {
  name                = "${var.env}-app"
  location            = var.location
  resource_group_name = var.resource_group_name
  service_plan_id     = azurerm_service_plan.plan.id

  virtual_network_subnet_id = var.subnet_id

  public_network_access_enabled = false

  site_config {}
}