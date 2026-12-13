variable "environment" {
  description = "Environment name (e.g., dev, test, prod)."
  type        = string
}

variable "project_name" {
  description = "Project prefix used for resource naming."
  type        = string
  default     = "nexthop"
}

variable "resource_groups" {
  description = "Map of Resource Groups to create."
  type = map(object({
    location = string
  }))
}

variable "vnets" {
  description = "Map of Virtual Networks to create."
  type = map(object({
    rg_key        = string
    address_space = list(string)
    dns_servers   = optional(list(string), null)
  }))
}

variable "subnets" {
  description = "Map of Subnets to create."
  type = map(object({
    vnet_key         = string
    address_prefixes = list(string)
  }))
}

variable "nsgs" {
  description = "Map of Network Security Groups to create."
  type = map(object({
    rg_key     = string
    subnet_key = optional(string, null)
    security_rules = optional(list(object({
      name                       = string
      priority                   = number
      direction                  = string
      access                     = string
      protocol                   = string
      source_port_range          = string
      destination_port_range     = string
      source_address_prefix      = string
      destination_address_prefix = string
    })), [])
  }))
  default = {}
}

variable "public_ips" {
  description = "Map of Public IPs to create."
  type = map(object({
    rg_key            = string
    allocation_method = optional(string, "Static")
    sku               = optional(string, "Standard")
    domain_name_label = optional(string, null)
  }))
  default = {}
}

variable "vms" {
  description = "Map of Linux Virtual Machines to create."
  type = map(object({
    rg_key        = string
    subnet_key    = string
    public_ip_key = optional(string, null)
    size          = optional(string, "Standard_B1s")
  }))
}

variable "admin_username" {
  description = "Administrator username for the Linux VMs."
  type        = string
  default     = "azureuser"
}

variable "admin_password" {
  description = "Administrator password for the Linux VMs."
  type        = string
  sensitive   = true
}

variable "disable_password_authentication" {
  description = "Whether to disable password authentication on the Linux VMs."
  type        = bool
  default     = false
}

variable "tags" {
  description = "Additional tags to apply to all resources."
  type        = map(string)
  default     = {}
}
