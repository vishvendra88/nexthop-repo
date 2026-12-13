environment             = "dev"
location                = "eastus"
project_name            = "nexthop"
vnet_address_space      = ["10.10.0.0/16"]
subnet_address_prefixes = ["10.10.1.0/24"]
vm_size                 = "Standard_B1s"

# Set via TF_VAR_ssh_public_key, -var, or uncomment below before applying:
# ssh_public_key = "ssh-rsa AAAA..."

