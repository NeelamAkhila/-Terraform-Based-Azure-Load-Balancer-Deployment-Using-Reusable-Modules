resource "azurerm_public_ip" "pip" {
  count               = var.pip-count
  name                = "${var.pip-name}-${count.index + 1}"
  resource_group_name = var.rg-name
  location            = var.loc-name
  allocation_method   = "Static"

  tags = {
    environment = "Production"
  }
}