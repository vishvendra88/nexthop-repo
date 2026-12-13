variable "name" {
  description = "Name of the Virtual Network."
  type        = string
}

variable "location" {
  description = "Azure region where the Virtual Network will be created."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the Resource Group containing the Virtual Network."
  type        = string
}

variable "address_space" {
  description = "Address space(s) for the Virtual Network in CIDR notation."
  type        = list(string)
}

variable "dns_servers" {
  description = "Optional list of custom DNS server IP addresses."
  type        = list(string)
  default     = null
}

variable "tags" {
  description = "Tags to apply to the Virtual Network."
  type        = map(string)
  default     = {}
}

