output "appservice_plan_id" {
  description = "ID du App Service Plan créé"
  value       = azurerm_service_plan.app_plan.id
}

output "appservice_name" {
  description = "Nom de l’App Service (Web App)"
  value       = azurerm_app_service.app.name
}

output "appservice_default_hostname" {
  description = "URL par défaut de l’App Service"
  value       = azurerm_app_service.app.default_site_hostname
}

output "appservice_id" {
  description = "ID de l’App Service"
  value       = azurerm_app_service.app.id
}
