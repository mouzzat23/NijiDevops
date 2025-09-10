
resource "azurerm_service_plan" "app_plan" {
  name                = var.plan_name
  location            = var.location
  resource_group_name = var.rg_name
  os_type             = "Linux"

  sku_name = var.sku_name
}


resource "azurerm_app_service" "app" {
  name                = var.app_name
  location            = var.location
  resource_group_name = var.rg_name
  app_service_plan_id = azurerm_service_plan.app_plan.id  

  site_config {
     linux_fx_version = "PHP|8.2"
  }

  app_settings = {
    "WEBSITES_ENABLE_APP_SERVICE_STORAGE" = "false"
  }
}
