locals {
  env = terraform.workspace
}

module "resource_group" {
  source = "./modules/resource-group"

  env = local.env
}