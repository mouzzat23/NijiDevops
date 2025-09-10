variable "location" {
  description = "La région Azure où déployer les ressources"
  type        = string
}

variable "rg_name" {
  description = "Nom du Resource Group"
  type        = string
}

variable "app_name" {
  description = "Nom de l'App Service"
  type        = string
}

variable "plan_name" {
  description = "Nom du plan App Service"
  type        = string
}

variable "sku_name" {
  description = "SKU du plan App Service"
  type        = string
}
