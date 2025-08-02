
variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
  default     = "fastapp-rg"
}

variable "location" {
  description = "Azure region to deploy resources"
  type        = string
  default     = "East US"
}

variable "acr_name" {
  description = "Name of the Azure Container Registry"
  type        = string
  default     = "fastappacr"
}

variable "app_name" {
  description = "Base name for the application resources"
  type        = string
  default     = "fastapp"
}

variable "image_tag" {
  description = "Docker image tag for the backend and frontend images"
  type        = string
  default     = "latest"
}
