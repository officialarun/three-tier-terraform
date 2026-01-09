resource "azurerm_public_ip" "this" {
  name                = "${var.name}-pip"
  location            = var.location
  resource_group_name = var.resource_group_name
  allocation_method   = "Static"
  sku                 = "Standard"
  tags                = var.tags
}

resource "azurerm_application_gateway" "this" {
  name                = "${var.name}-appgw"
  location            = var.location
  resource_group_name = var.resource_group_name
  sku {
    name     = "WAF_v2"
    tier     = "WAF_v2"
    capacity = 1
  }

  gateway_ip_configuration {
    name      = "appgw-ipcfg"
    subnet_id = var.private_subnet_ids[0]
  }

  frontend_port {
    name = "https-port"
    port = 443
  }

  frontend_ip_configuration {
    name                 = "publicfrontend"
    public_ip_address_id = azurerm_public_ip.this.id
  }

  backend_address_pool {
    name = "backendPool"
    ip_addresses = var.backend_private_ips
  }

  http_listener {
    name                           = "https-listener"
    frontend_ip_configuration_name = "publicfrontend"
    frontend_port_name             = "https-port"
    protocol                       = "Https"
    ssl_certificate_name           = var.pfx_base64 != "" ? "appgw-cert" : ""
  }

  request_routing_rule {
    name                       = "rule1"
    rule_type                  = "Basic"
    http_listener_name         = "https-listener"
    backend_address_pool_name  = "backendPool"
    backend_http_settings_name = "httpsettings"
  }

  backend_http_settings {
    name                           = "httpsettings"
    port                           = 443
    protocol                       = "Https"
    cookie_based_affinity          = "Disabled"
    pick_host_name_from_backend_address = false
    request_timeout                = 30
  }

  probe {
    name                = "healthprobe"
    protocol            = "Https"
    host                = "localhost"
    path                = "/"
    interval            = 30
    timeout             = 30
    unhealthy_threshold = 3
  }

  dynamic "ssl_certificate" {
    for_each = var.pfx_base64 != "" ? [1] : []
    content {
      name     = "appgw-cert"
      data     = var.pfx_base64
      password = var.pfx_password
    }
  }

  tags = var.tags
}

output "public_ip" { value = azurerm_public_ip.this.ip_address }
output "fqdn" { value = azurerm_public_ip.this.fqdn }
output "appgw_id" { value = azurerm_application_gateway.this.id }
