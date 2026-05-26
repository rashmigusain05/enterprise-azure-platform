variable "env" {}
variable "resource_group_name" {}
variable "location" {}
variable "sql_admin_username" {}
variable "sql_admin_password" {}

resource "azurerm_mssql_server" "sql" {
  name                         = "${var.env}-sql-server"
  resource_group_name          = var.resource_group_name
  location                     = var.location
  version                      = "12.0"
  administrator_login          = var.sql_admin_username
  administrator_login_password = var.sql_admin_password

  public_network_access_enabled = false
}

resource "azurerm_mssql_database" "db" {
  name      = "appdb"
  server_id = azurerm_mssql_server.sql.id
  sku_name  = "S1"
}