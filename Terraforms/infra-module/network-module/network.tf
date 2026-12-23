resource "azurerm_virtual_network" "vnet" {
    name=var.vnet-name
    address_space=var.vnet-address-space
    resource_group_name=var.rg-name
    location=var.loc-name
  
}


resource "azurerm_subnet" "subnet" {
    name=var.subnet-name
    resource_group_name=var.rg-name
    virtual_network_name=azurerm_virtual_network.vnet.name
    address_prefixes=var.sub-ip

}