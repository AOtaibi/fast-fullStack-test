
provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "rg" {
  name     = var.resource_group_name
  location = var.location
}

resource "azurerm_container_registry" "acr" {
  name                = var.acr_name
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  sku                 = "Basic"
  admin_enabled       = true
}

resource "azurerm_container_group" "backend_aci" {
  name                = "${var.app_name}-backend"
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  ip_address_type     = "Public"
  os_type             = "Linux"
  dns_name_label      = "${var.app_name}-backend-${random_string.suffix.result}"
  
  container {
    name   = "backend"
    image  = "${azurerm_container_registry.acr.login_server}/backend:${var.image_tag}"
    cpu    = 1.0
    memory = 1.5
    ports {
      port     = 8000
      protocol = "TCP"
    }
  }

  # Environment variables for backend (if any)
  # environment_variables = {
  #   "DATABASE_URL": "sqlite:///./sql_app.db" # Example, adjust as needed
  # }

  identity {
    type = "SystemAssigned"
  }

  tags = {
    environment = "development"
  }
}

resource "azurerm_container_group" "frontend_aci" {
  name                = "${var.app_name}-frontend"
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  ip_address_type     = "Public"
  os_type             = "Linux"
  dns_name_label      = "${var.app_name}-frontend-${random_string.suffix.result}"

  container {
    name   = "frontend"
    image  = "${azurerm_container_registry.acr.login_server}/frontend:${var.image_tag}"
    cpu    = 1.0
    memory = 1.5
    ports {
      port     = 3000
      protocol = "TCP"
    }
  }

  # Environment variables for frontend to point to backend
  environment_variables = {
    "REACT_APP_BACKEND_URL": "http://${azurerm_container_group.backend_aci.fqdn}:8000"
  }

  identity {
    type = "SystemAssigned"
  }

  tags = {
    environment = "development"
  }
}

resource "random_string" "suffix" {
  length  = 8
  special = false
  upper   = false
  numeric = true
}
