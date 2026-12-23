resource "azurerm_network_interface" "nic" {
  count               = var.nic-count
  name                = "${var.nic-name}-${count.index + 1}"
  location            = var.loc-name
  resource_group_name = var.rg-name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = var.sub-id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = var.pip-id[count.index]
  }
}
