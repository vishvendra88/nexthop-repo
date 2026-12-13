environment             = "test"
location                = "eastus"
project_name            = "nexthop"
vnet_address_space      = ["10.20.0.0/16"]
subnet_address_prefixes = ["10.20.1.0/24"]
vm_size                 = "Standard_B2s"

# Set via TF_VAR_ssh_public_key, -var, or uncomment below before applying:
# ssh_public_key = "ssh-rsa AAAA..."

