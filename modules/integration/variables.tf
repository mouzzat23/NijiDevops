variable "app_service_id" {
  description = "L'ID de l'App Service à connecter à la VNet"
  type        = string
}

variable "subnet_id" {
  description = "L'ID du subnet cible pour l'intégration réseau"
  type        = string
}
