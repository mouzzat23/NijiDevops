variable "storage_account_name" {
  type        = string
  description = "Nom du compte de stockage"
}

variable "container_name" {
  type        = string
  description = "Nom du container"
}

variable "rg_name" {
  type        = string
  description = "Nom du resource group"
}

variable "location" {
  type        = string
  description = "Région Azure"
}
