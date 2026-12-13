locals {
  name_prefix = "${var.project_name}-${var.environment}"
  common_tags = merge(
    {
      Environment = var.environment
      Project     = var.project_name
      ManagedBy   = "Terraform"
    },
    var.tags
  )
}

module "rg" {
  source = "../../modules/rg"

  name     = "${local.name_prefix}-rg"
  location = var.location
  tags     = local.common_tags
}

module "vnet" {
  source = "../../modules/vnet"

  name                = "${local.name_prefix}-vnet"
  location            = module.rg.location
  resource_group_name = module.rg.name
  address_space       = var.vnet_address_space
  tags                = local.common_tags
}

module "subnet" {
  source = "../../modules/subnet"

  name                 = "${local.name_prefix}-subnet"
  resource_group_name  = module.rg.name
  virtual_network_name = module.vnet.name
  address_prefixes     = var.subnet_address_prefixes
}

module "public_ip" {
  source = "../../modules/public_ip"

  name                = "${local.name_prefix}-pip"
  location            = module.rg.location
  resource_group_name = module.rg.name
  tags                = local.common_tags
}

module "vm" {
  source = "../../modules/vm"

  name                            = "${local.name_prefix}-vm"
  location                        = module.rg.location
  resource_group_name             = module.rg.name
  subnet_id                       = module.subnet.id
  public_ip_address_id            = module.public_ip.id
  size                            = var.vm_size
  admin_username                  = var.admin_username
  ssh_public_key                  = var.ssh_public_key
  admin_password                  = var.admin_password
  disable_password_authentication = var.disable_password_authentication
  tags                            = local.common_tags
}

