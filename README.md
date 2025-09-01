# Azure SQL Staging Tables for SeaMose Integration

This Tofu (Terraform fork) project provisions Azure SQL Database with staging tables for POC purpose.

## Prerequisites

- Azure CLI installed and configured
- Tofu (Terraform fork) 1.0.0 or later
- VS Code with Terraform extension

## Setup

1. Clone this repository
2. Install recommended VS Code extensions (Terraform, Python)
3. Create a `terraform.tfvars` file with your configuration (see below)
4. Initialize Tofu:
   ```sh
   tofu init
   ```
5. Validate configuration:
   ```sh
   tofu validate
   ```
6. Create and review execution plan:
   ```sh
   tofu plan -out=tfplan
   ```
7. Apply the plan:
   ```sh
   tofu apply tfplan
   ```

   Confirm the action by typing 'yes' when prompted.

This will provision:

- Resource Group
- SQL Server
- SQL Database
- Firewall Rule

Provisioning may take several minutes.

Update `terraform.tfvars` with your specific values:

```hcl
environment        = "poc"
location           = "eastus2"
sql_admin_password = "YourStrongPassword123!" # Use a strong password
```

**Security Note:**

- Do NOT commit `terraform.tfvars` or any `.tfvars` files to version control. These files are already excluded in `.gitignore` for your safety.
- Store secrets securely and consider using environment variables or a secrets manager for production.

## Usage

### Provision Azure SQL resources

```sh
tofu init
tofu plan
tofu apply
```

### Create staging tables and insert sample data

### Create staging tables and insert sample data

Use the provided Python script for all SQL execution and verification:

Install dependencies:

```sh
pip install pyodbc
```

Run the verification script:

```sh
python scripts/verify_with_python.py
```

This script will:

- Connect to Azure SQL
- Create tables
- Insert sample data
- Verify record counts in each staging table

## Project Structure

- `terraform/` - Infrastructure as code for Azure SQL (Tofu compatible)
- `sql/` - SQL scripts for table creation and sample data
- `scripts/` - Python verification and utility scripts

## Additional Notes

- All code is commented for clarity and maintainability
- For production, review firewall rules and restrict public access

## References

- [Tofu Azure Provider](https://registry.terraform.io/providers/opentofu/azurerm/latest/docs)




# Destroy any existing state

cd terraform
tofu destroy -auto-approve 2>/dev/null || true

# Remove terraform state files

rm -rf .terraform* terraform.tfstate* tfplan*

# Delete resource group if it exists

az group delete --name sea-mos-rg --yes --no-wait 2>/dev/null || true
