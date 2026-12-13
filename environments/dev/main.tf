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
  source   = "../../modules/rg"
  for_each = var.resource_groups

  name     = "${local.name_prefix}-${each.key}-rg"
  location = each.value.location
  tags     = local.common_tags
}

module "vnet" {
  source   = "../../modules/vnet"
  for_each = var.vnets

  name                = "${local.name_prefix}-${each.key}-vnet"
  location            = module.rg[each.value.rg_key].location
  resource_group_name = module.rg[each.value.rg_key].name
  address_space       = each.value.address_space
  dns_servers         = each.value.dns_servers
  tags                = local.common_tags
}

module "subnet" {
  source   = "../../modules/subnet"
  for_each = var.subnets

  name                 = "${local.name_prefix}-${each.key}-subnet"
  resource_group_name  = module.rg[var.vnets[each.value.vnet_key].rg_key].name
  virtual_network_name = module.vnet[each.value.vnet_key].name
  address_prefixes     = each.value.address_prefixes
}

module "nsg" {
  source   = "../../modules/nsg"
  for_each = var.nsgs

  name                = "${local.name_prefix}-${each.key}-nsg"
  location            = module.rg[each.value.rg_key].location
  resource_group_name = module.rg[each.value.rg_key].name
  subnet_id           = each.value.subnet_key != null ? module.subnet[each.value.subnet_key].id : null
  security_rules      = each.value.security_rules
  tags                = local.common_tags
}

module "public_ip" {
  source   = "../../modules/public_ip"
  for_each = var.public_ips

  name                = "${local.name_prefix}-${each.key}-pip"
  location            = module.rg[each.value.rg_key].location
  resource_group_name = module.rg[each.value.rg_key].name
  allocation_method   = each.value.allocation_method
  sku                 = each.value.sku
  domain_name_label   = each.value.domain_name_label
  tags                = local.common_tags
}

module "vm" {
  source   = "../../modules/vm"
  for_each = var.vms

  name                            = "${local.name_prefix}-${each.key}-vm"
  location                        = module.rg[each.value.rg_key].location
  resource_group_name             = module.rg[each.value.rg_key].name
  subnet_id                       = module.subnet[each.value.subnet_key].id
  public_ip_address_id            = each.value.public_ip_key != null ? module.public_ip[each.value.public_ip_key].id : null
  size                            = each.value.size
  admin_username                  = var.admin_username
  admin_password                  = var.admin_password
  disable_password_authentication = var.disable_password_authentication
  tags                            = local.common_tags
}
