
# Detect current public IP address if not provided by user
data "http" "my_current_ip" {
  count = var.my_ip_address == "" ? 1 : 0
  url   = "https://api.ipify.org"
}


# Local values for IP and firewall rules
locals {
  # Use provided IP or auto-detected IP
  current_ip = var.my_ip_address != "" ? var.my_ip_address : try(data.http.my_current_ip[0].response_body, "0.0.0.0")

  # Combine current IP and any additional IP ranges for firewall rules
  default_firewall_rules = concat(
    [{
      name     = "AllowCurrentIP"
      start_ip = local.current_ip
      end_ip   = local.current_ip
    }],
    var.additional_ip_ranges
  )
}


# Create Azure Resource Group for all resources
resource "azurerm_resource_group" "main" {
  name     = var.resource_group_name
  location = var.location
  tags = {
    environment = var.environment
    project     = "sea-mos"
  }
}


# Create Azure SQL Server instance
resource "azurerm_mssql_database" "main" {
  name           = var.sql_database_name
  server_id      = azurerm_mssql_server.main.id
  collation      = "SQL_Latin1_General_CP1_CI_AS"
  sku_name       = var.sql_database_sku
  max_size_gb    = 2  # Basic tier max is 2GB - perfect for POC
  zone_redundant = false

  # For Basic tier, these settings are fixed
  read_scale = false

  tags = {
    environment = var.environment
    purpose     = "poc"
    cost-center = "low"
  }

  lifecycle {
    ignore_changes = [
      max_size_gb  # Allow Azure to manage storage
    ]
  }
}


# Create Azure SQL Database inside the SQL Server
# Create SQL Server with minimal config for POC
resource "azurerm_mssql_server" "main" {
  name                         = var.sql_server_name
  resource_group_name          = azurerm_resource_group.main.name
  location                     = azurerm_resource_group.main.location
  version                      = "12.0"
  administrator_login          = var.sql_admin_username
  administrator_login_password = var.sql_admin_password
  minimum_tls_version          = "1.2"  # Minimum security for POC
  
  tags = {
    environment = var.environment
    purpose     = "poc"
  }
}


# Optionally allow Azure services to access SQL Server (recommended for integration)
resource "azurerm_mssql_firewall_rule" "allow_azure_services" {
  count            = var.allow_azure_services ? 1 : 0
  name             = "AllowAzureServices"
  server_id        = azurerm_mssql_server.main.id
  start_ip_address = "0.0.0.0"
  end_ip_address   = "0.0.0.0"
}


# Create firewall rules for current and additional IP ranges
resource "azurerm_mssql_firewall_rule" "custom_rules" {
  for_each = { for idx, rule in local.default_firewall_rules : rule.name => rule }

  name             = each.value.name
  server_id        = azurerm_mssql_server.main.id
  start_ip_address = each.value.start_ip
  end_ip_address   = each.value.end_ip
}









