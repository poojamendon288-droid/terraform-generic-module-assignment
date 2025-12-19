# -------------------------------
# Resource Group Module
# -------------------------------
module "rg_module" {
  source       = "../../module/azurerm_resource_grp"
  rg_config    = var.resource_groups
}

# -------------------------------
# Storage Account Module
# -------------------------------
module "storage_module" {
  depends_on     = [module.rg_module]
  source         = "../../module/azurerm_storage_account"
  storage_config = var.storage_accounts
}

# -------------------------------
# Virtual Network Module
# -------------------------------
module "network_module" {
  depends_on   = [module.rg_module]
  source       = "../../module/azurerm_networks"
  network_data = var.networks
}

# -------------------------------
# Network Security Group Module
# -------------------------------
module "nsg_module" {
  depends_on = [
    module.rg_module,
    module.network_module
  ]

  source   = "../../module/azurerm_nsg"
  nsg_data = var.network_security_groups
}

# -------------------------------
# Public IP Module
# -------------------------------
module "public_ip_module" {
  depends_on   = [module.rg_module]
  source       = "../../module/azurerm_public_ip"
  public_ips   = var.public_ip_details
}

# -------------------------------
# Compute / NIC / VM Module
# -------------------------------
module "compute_module" {
  depends_on = [
    module.rg_module,
    module.network_module
  ]

  source   = "../../module/compute"
  vm_specs = var.virtual_machines
}

# -------------------------------
# Key Vault Module
# -------------------------------
module "keyvault_module" {
  depends_on    = [module.rg_module]
  source        = "../../module/azurerm_key_vault"
  kv_config     = var.keyvaults
}

# -------------------------------
# Key Vault Secrets Module
# -------------------------------
module "keyvault_secret_module" {
  depends_on = [module.keyvault_module]
  source     = "../../module/azurerm_kv_secret"

  kv_inputs  = var.keyvault_data
  secrets    = var.keyvault_secrets
}

# -------------------------------
# MSSQL Server Module
# -------------------------------
module "sql_server_module" {
  depends_on     = [module.rg_module]
  source         = "../../module/azurerm_sql_server"
  sql_servers    = var.sql_server_configs
}

# -------------------------------
# MSSQL Database Module
# -------------------------------
module "sql_database_module" {
  depends_on = [
    module.sql_server_module,
    module.rg_module
  ]

  source        = "../../module/azurerm_sql_database"
  databases     = var.sql_database_configs
}
