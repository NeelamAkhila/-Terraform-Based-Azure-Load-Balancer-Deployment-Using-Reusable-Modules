

module "Rg-01" {
  source = "../infra-module/Rg-module"
    rg-name = "Akhila-RG"
    loc-name = "East US"
}

module "network" {
    source = "../infra-module/network-module"
    vnet-name = "Akhila-Vnet"
    vnet-address-space = ["10.0.0.0/16"]
    subnet-name = "Akhila-Subnet"
    sub-ip = ["10.0.1.0/24"]
    rg-name = module.Rg-01.resource_group_name
    loc-name = module.Rg-01.resource_group_location
} 

module "pip" {
  source    = "../infra-module/PIP-module"
  pip-name  = "Akhila-PIP"
  pip-count = 3

  rg-name  = module.Rg-01.resource_group_name
  loc-name = module.Rg-01.resource_group_location
}

module "nic" {
    source = "../infra-module/nic-module"
    nic-name = "Akhila-NIC"
    rg-name = module.Rg-01.resource_group_name
    loc-name = module.Rg-01.resource_group_location
    sub-id = module.network.subnet_id
    pip-id = module.pip.public_ip_id
   
}


module "vm" {
  source = "../infra-module/vm-module"
  vm-name  = "Akhila-VM"
  vm-count = 2
  rg-name  = module.Rg-01.resource_group_name
  loc-name = module.Rg-01.resource_group_location
  nic-id = module.nic.nic_id
  
}




module "lb" {
  source   = "../infra-module/load-balancer-module"
  lb-name  = "Akhila-LB"
  rg-name  = module.Rg-01.resource_group_name
  loc-name = module.Rg-01.resource_group_location
  pip-id   = module.pip.public_ip_id[2]
  nic_id  = module.nic.nic_id
}




