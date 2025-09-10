output "vnet_integration_id" {
  description = "ID de la configuration d’intégration VNet"
  value       = azurerm_app_service_virtual_network_swift_connection.vnet_integration.id
}
