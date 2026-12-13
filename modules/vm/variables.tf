variable "name" {
  description = "Name of the Linux Virtual Machine."
  type        = string
}

variable "nic_name" {
  description = "Optional name for the Network Interface. Defaults to '<name>-nic'."
  type        = string
  default     = null
}

variable "location" {
  description = "Azure region where the VM and NIC will be created."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the Resource Group containing the VM and NIC."
  type        = string
}

variable "subnet_id" {
  description = "ID of the Subnet to attach the VM Network Interface to."
  type        = string
}

variable "public_ip_address_id" {
  description = "Optional ID of a Public IP resource to associate with the VM NIC."
  type        = string
  default     = null
}

variable "private_ip_address_allocation" {
  description = "Private IP allocation method (Dynamic or Static)."
  type        = string
  default     = "Dynamic"
}

variable "size" {
  description = "Azure VM size."
  type        = string
  default     = "Standard_B1s"
}

variable "admin_username" {
  description = "Administrator username for the Virtual Machine."
  type        = string
  default     = "azureuser"
}

variable "admin_password" {
  description = "Administrator password (required if disable_password_authentication is false)."
  type        = string
  default     = null
  sensitive   = true
}

variable "ssh_public_key" {
  description = "SSH public key for the admin user."
  type        = string
  default     = null
}

variable "disable_password_authentication" {
  description = "Whether to disable password authentication on the Linux VM."
  type        = bool
  default     = true
}

variable "os_disk_caching" {
  description = "Caching type for the OS disk."
  type        = string
  default     = "ReadWrite"
}

variable "os_disk_storage_account_type" {
  description = "Storage account type for the OS disk."
  type        = string
  default     = "Standard_LRS"
}

variable "source_image_reference" {
  description = "Source image reference for the Virtual Machine."
  type = object({
    publisher = string
    offer     = string
    sku       = string
    version   = string
  })
  default = {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts-gen2"
    version   = "latest"
  }
}

variable "tags" {
  description = "Tags to apply to the VM and NIC."
  type        = map(string)
  default     = {}
}

