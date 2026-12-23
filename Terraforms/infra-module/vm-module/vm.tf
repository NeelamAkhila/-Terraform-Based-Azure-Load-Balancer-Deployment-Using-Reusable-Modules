resource "azurerm_linux_virtual_machine" "vm" {
  count               = var.vm-count
  name                = "${var.vm-name}-${count.index + 1}"
  resource_group_name = var.rg-name
  location            = var.loc-name
  size                = "Standard_D2als_v7"

  admin_username = "Akhila"

  network_interface_ids = [var.nic-id[count.index]]

  admin_password                  = "Akhila@123456"
  disable_password_authentication = false

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts-gen2"
    version   = "latest"
  }
}

