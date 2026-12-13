output "resource_group_name" {
  description = "Name of the Resource Group."
  value       = module.rg.name
}

output "vnet_id" {
  description = "ID of the Virtual Network."
  value       = module.vnet.id
}

output "subnet_id" {
  description = "ID of the Subnet."
  value       = module.subnet.id
}

output "public_ip_address" {
  description = "Allocated Public IP address."
  value       = module.public_ip.ip_address
}

output "vm_id" {
  description = "ID of the Virtual Machine."
  value       = module.vm.vm_id
}

output "vm_private_ip" {
  description = "Private IP address of the Virtual Machine."
  value       = module.vm.private_ip_address
}

