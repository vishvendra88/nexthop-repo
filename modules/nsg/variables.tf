variable "name" {
  description = "Name of the Network Security Group."
  type        = string
}

variable "location" {
  description = "Azure region where the Network Security Group will be created."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the Resource Group containing the Network Security Group."
  type        = string
}

variable "subnet_id" {
  description = "Optional Subnet ID to associate with this Network Security Group."
  type        = string
  default     = null
}

variable "network_interface_id" {
  description = "Optional Network Interface ID to associate with this Network Security Group."
  type        = string
  default     = null
}

variable "security_rules" {
  description = "List of security rules for the Network Security Group."
  type = list(object({
    name                       = string
    priority                   = number
    direction                  = string
    access                     = string
    protocol                   = string
    source_port_range          = string
    destination_port_range     = string
    source_address_prefix      = string
    destination_address_prefix = string
  }))
  default = []
}

variable "tags" {
  description = "Tags to apply to the Network Security Group."
  type        = map(string)
  default     = {}
}

