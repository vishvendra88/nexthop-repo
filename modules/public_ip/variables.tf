variable "name" {
  description = "Name of the Public IP resource."
  type        = string
}

variable "location" {
  description = "Azure region where the Public IP will be created."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the Resource Group containing the Public IP."
  type        = string
}

variable "allocation_method" {
  description = "Allocation method for the Public IP (Static or Dynamic)."
  type        = string
  default     = "Static"
}

variable "sku" {
  description = "SKU of the Public IP (Basic or Standard)."
  type        = string
  default     = "Standard"
}

variable "domain_name_label" {
  description = "Optional DNS domain name label for the Public IP."
  type        = string
  default     = null
}

variable "tags" {
  description = "Tags to apply to the Public IP."
  type        = map(string)
  default     = {}
}

