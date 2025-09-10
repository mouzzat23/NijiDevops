terraform {
  required_version = ">= 1.3.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0"
    }
  }

}

provider "azurerm" {
  features {}
}

module "network" {
  source                          = "./modules/network"
  location                        = var.location
  rg_name                         = var.rg_name
  vnet_name                       = var.vnet_name
  vnet_address_space              = var.vnet_address_space
  subnet_appservice_prefix        = var.subnet_appservice_prefix
  subnet_appservice_name          = var.subnet_appservice_name
  subnet_mysql_prefix             = var.subnet_mysql_prefix
  subnet_mysql_name               = var.subnet_mysql_name
}

module "storage" {
  source                = "./modules/storage"
  location              = var.location
  rg_name               = var.rg_name
  storage_account_name  = var.storage_account_name
  container_name        = var.container_name
}

module "appservice" {
  source = "./modules/appservice"
  rg_name     = var.rg_name
  location    = var.location
  app_name    = var.app_name
  plan_name   = var.plan_name
  sku_name    = var.sku_name
}

module "integration" {
  source         = "./modules/integration"
  app_service_id = module.appservice.appservice_id
  subnet_id      = module.network.subnet_id
}

module "database" {
  source            = "./modules/database"
  location          = var.location
  rg_name           = var.rg_name
  mysql_name        = var.mysql_name
  db_name           = var.db_name
  admin_username    = var.admin_username
  admin_password    = var.admin_password
  mysql_sku_name    = var.mysql_sku_name
  mysql_version     = var.mysql_version
  zone              = var.mysql_zone
  storage_gb        = var.storage_gb
  subnet_id         = module.network.subnet_mysql_id
}
