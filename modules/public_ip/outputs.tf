output "id" {
  description = "ID of the Public IP."
  value       = azurerm_public_ip.this.id
}

output "name" {
  description = "Name of the Public IP."
  value       = azurerm_public_ip.this.name
}

output "ip_address" {
  description = "Allocated public IP address."
  value       = azurerm_public_ip.this.ip_address
}

output "fqdn" {
  description = "Fully qualified domain name if domain_name_label is set."
  value       = azurerm_public_ip.this.fqdn
}

