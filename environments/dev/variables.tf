variable "environment" {
  description = "Environment name (e.g., dev, test, prod)."
  type        = string
}

variable "location" {
  description = "Azure region for all environment resources."
  type        = string
  default     = "eastus"
}

variable "project_name" {
  description = "Project prefix used for resource naming."
  type        = string
  default     = "nexthop"
}

variable "vnet_address_space" {
  description = "Address space for the Virtual Network."
  type        = list(string)
}

variable "subnet_address_prefixes" {
  description = "Address prefixes for the VM Subnet."
  type        = list(string)
}

variable "vm_size" {
  description = "Azure VM size."
  type        = string
  default     = "Standard_B1s"
}

variable "admin_username" {
  description = "Administrator username for the Linux VM."
  type        = string
  default     = "azureuser"
}

variable "ssh_public_key" {
  description = "SSH public key for VM authentication."
  type        = string
  default     = null
}

variable "admin_password" {
  description = "Administrator password if password authentication is enabled."
  type        = string
  default     = null
  sensitive   = true
}

variable "disable_password_authentication" {
  description = "Whether to disable password authentication on the Linux VM."
  type        = bool
  default     = true
}

variable "tags" {
  description = "Additional tags to apply to all resources."
  type        = map(string)
  default     = {}
}

