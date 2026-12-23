
output "lb_id" {
  value = azurerm_lb.lb.id
}

output "backend_pool_id" {
  value = azurerm_lb_backend_address_pool.backend.id
}

output "frontend_ip_configuration" {
  value = azurerm_lb.lb.frontend_ip_configuration
}
