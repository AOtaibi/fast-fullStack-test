
output "acr_login_server" {
  value       = azurerm_container_registry.acr.login_server
  description = "Login server for the Azure Container Registry"
}

output "backend_aci_fqdn" {
  value       = azurerm_container_group.backend_aci.fqdn
  description = "Fully Qualified Domain Name of the backend ACI"
}

output "frontend_aci_fqdn" {
  value       = azurerm_container_group.frontend_aci.fqdn
  description = "Fully Qualified Domain Name of the frontend ACI"
}
