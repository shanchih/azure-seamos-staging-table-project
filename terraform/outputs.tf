# Outputs for Azure SQL deployment
# These outputs provide connection details and configuration for integration and automation.
#
# Security Note: Do not expose sensitive outputs (like connection strings) in logs, UIs, or public documentation.

output "sql_server_fqdn" {
  description = "Fully qualified domain name of the SQL Server"
  value       = azurerm_mssql_server.main.fully_qualified_domain_name
}

output "database_name" {
  description = "Name of the SQL Database"
  value       = azurerm_mssql_database.main.name
}

output "sql_admin_username" {
  description = "SQL Server admin username"
  value       = var.sql_admin_username
}

output "current_ip_address" {
  description = "Current IP address used for firewall rules"
  value       = local.current_ip
}

output "firewall_rules_created" {
  description = "List of firewall rules created"
  value       = [for rule in local.default_firewall_rules : rule.name]
}

output "connection_string" {
  description = "SQL connection string (sensitive)"
  value       = "Server=tcp:${azurerm_mssql_server.main.fully_qualified_domain_name},1433;Database=${azurerm_mssql_database.main.name};User ID=${var.sql_admin_username};Password=${var.sql_admin_password};Encrypt=true;TrustServerCertificate=false;Connection Timeout=30;"
  sensitive   = true
}
