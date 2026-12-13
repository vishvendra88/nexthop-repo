variable "name" {
  description = "Name of the Subnet."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the Resource Group containing the Virtual Network."
  type        = string
}

variable "virtual_network_name" {
  description = "Name of the Virtual Network where the Subnet will be created."
  type        = string
}

variable "address_prefixes" {
  description = "Address prefixes for the Subnet in CIDR notation."
  type        = list(string)
}

