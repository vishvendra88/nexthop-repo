output "resource_group_names" {
  description = "Map of Resource Group names."
  value       = { for k, v in module.rg : k => v.name }
}

output "vnet_ids" {
  description = "Map of Virtual Network IDs."
  value       = { for k, v in module.vnet : k => v.id }
}

output "subnet_ids" {
  description = "Map of Subnet IDs."
  value       = { for k, v in module.subnet : k => v.id }
}

output "nsg_ids" {
  description = "Map of Network Security Group IDs."
  value       = { for k, v in module.nsg : k => v.id }
}

output "public_ip_addresses" {
  description = "Map of allocated Public IP addresses."
  value       = { for k, v in module.public_ip : k => v.ip_address }
}

output "vm_ids" {
  description = "Map of Virtual Machine IDs."
  value       = { for k, v in module.vm : k => v.vm_id }
}

output "vm_private_ips" {
  description = "Map of Virtual Machine private IP addresses."
  value       = { for k, v in module.vm : k => v.private_ip_address }
}
