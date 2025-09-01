
# Name of the resource group to be created or used in Azure
variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
  default     = "sea-mos-rg"
}


# Azure region where resources will be deployed (e.g., eastus, westus)
variable "location" {
  description = "Azure region"
  type        = string
  default     = "eastus"
}


# Name of the Azure SQL Server instance
variable "sql_server_name" {
  description = "Name of the SQL Server"
  type        = string
  default     = "sea-mos-sql-server"
}


# Name of the Azure SQL Database
variable "sql_database_name" {
  description = "Name of the SQL Database"
  type        = string
  default     = "sea-mos-db"
}


# Admin username for the SQL Server
variable "sql_admin_username" {
  description = "SQL Server admin username"
  type        = string
  default     = "sqladmin"
}


# Admin password for the SQL Server (marked as sensitive for security)
variable "sql_admin_password" {
  description = "SQL Server admin password"
  type        = string
  sensitive   = true
}


# Name of the environment (e.g., dev, test, prod)
variable "environment" {
  description = "Environment name"
  type        = string
  default     = "poc" # Changed from dev to poc
  validation {
    condition     = contains(["poc", "dev", "test"], var.environment)
    error_message = "For POC, use 'poc' environment."
  }
}

# Your current public IP address for SQL Server firewall rule
# Leave empty to auto-detect or set your specific IP
variable "my_ip_address" {
  description = "Your current public IP address for SQL Server firewall rule"
  type        = string
  default     = ""
}


# List of additional IP ranges to allow access to SQL Server
# Example: [{ name = "office", start_ip = "203.0.113.1", end_ip = "203.0.113.10" }]
variable "additional_ip_ranges" {
  description = "Additional IP ranges to allow access to SQL Server"
  type = list(object({
    name     = string
    start_ip = string
    end_ip   = string
  }))
  default = []
}


# Whether to allow Azure services to access the SQL Server (recommended for integration scenarios)
variable "allow_azure_services" {
  description = "Whether to allow Azure services to access the SQL Server"
  type        = bool
  default     = true
}

variable "sql_database_sku" {
  description = "SQL Database SKU for POC. Basic tier is recommended for cost and availability"
  type        = string
  default     = "Basic"
  validation {
    condition = contains([
      "Basic",      # $5/month - perfect for POC
      "S0",         # $25/month - if Basic not available
      "GP_S_Gen5_1" # Serverless - fallback option
    ], var.sql_database_sku)
    error_message = "For POC, use Basic, S0, or GP_S_Gen5_1 to minimize costs."
  }
}


# Recommendations:
# - Keep sensitive values (like passwords) out of version control
# - Use environment-specific values for dev, test, and prod
# - Document any custom IP ranges for future maintainers
# - Review firewall rules for security before production deployment
