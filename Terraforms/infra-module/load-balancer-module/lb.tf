
resource "azurerm_lb" "lb" {
  name                = var.lb-name
  location            = var.loc-name
  resource_group_name = var.rg-name
  sku                 = "Standard"

  frontend_ip_configuration {
    name                 = "Akhila-LB-Frontend"
    public_ip_address_id = var.pip-id
  }
}


resource "azurerm_lb_backend_address_pool" "backend" {
  name            = "Akhila-Backend-Pool"
  loadbalancer_id = azurerm_lb.lb.id
}


resource "azurerm_lb_probe" "probe" {
  name            = "Akhila-Health-Probe"
  loadbalancer_id = azurerm_lb.lb.id
  protocol        = "Http"
  port            = 80
  request_path    = "/"
}

resource "azurerm_lb_rule" "rule" {
  name                           = "Akhila-HTTP-Rule"
  loadbalancer_id                = azurerm_lb.lb.id
  protocol                       = "Tcp"
  frontend_port                  = 80
  backend_port                   = 80
  frontend_ip_configuration_name = "Akhila-LB-Frontend"
  backend_address_pool_ids       = [
    azurerm_lb_backend_address_pool.backend.id
  ]
  probe_id                       = azurerm_lb_probe.probe.id
}

resource "azurerm_network_interface_backend_address_pool_association" "nic_association" {
  count = 2

  network_interface_id    = var.nic_id[count.index]
  ip_configuration_name   = "internal"
  backend_address_pool_id = azurerm_lb_backend_address_pool.backend.id
}

