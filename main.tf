# Creates the resource group that contains the workflow infrastructure.
resource "azurerm_resource_group" "rg_workflow2_rg1" {
    name     = var.resource_group_name
    location = var.location
}

# Provides storage for the Logic App's application and workflow data.
resource "azurerm_storage_account" "sa_workflow2_sa1" {
    name                     = var.storage_account_name
    resource_group_name      = azurerm_resource_group.rg_workflow2_rg1.name
    location                 = azurerm_resource_group.rg_workflow2_rg1.location
    account_tier             = var.storage_account_tier
    account_replication_type = var.storage_account_replication_type
    depends_on = [
        azurerm_resource_group.rg_workflow2_rg1
    ]
}

# Defines the hosting plan used by the Logic App Standard instance.
resource "azurerm_service_plan" "sp_workflow2_sp1" {
    name                = var.service_plan_name
    location            = azurerm_resource_group.rg_workflow2_rg1.location
    resource_group_name = azurerm_resource_group.rg_workflow2_rg1.name

    os_type  = var.service_plan_os_type
    sku_name = var.service_plan_sku_name
    depends_on = [
        azurerm_resource_group.rg_workflow2_rg1
    ]
}

# Deploys the Logic App Standard workflow and assigns it a system-managed identity.
resource "azurerm_logic_app_standard" "lapp_workflow2_lapp1" {
    name                       = var.logic_app_name
    location                   = azurerm_resource_group.rg_workflow2_rg1.location
    resource_group_name        = azurerm_resource_group.rg_workflow2_rg1.name
    app_service_plan_id        = azurerm_service_plan.sp_workflow2_sp1.id
    storage_account_name       = azurerm_storage_account.sa_workflow2_sa1.name
    storage_account_access_key = azurerm_storage_account.sa_workflow2_sa1.primary_access_key

    depends_on = [
        azurerm_storage_account.sa_workflow2_sa1,
        azurerm_service_plan.sp_workflow2_sp1
    ]

    identity {
        type = "SystemAssigned"
    }
}

# Stores application secrets in Key Vault and grants the Logic App access to them.
resource "azurerm_key_vault" "kv_workflow2_vault2" {
    name                       = var.key_vault_name
    resource_group_name        = azurerm_resource_group.rg_workflow2_rg1.name
    location                   = azurerm_resource_group.rg_workflow2_rg1.location
    tenant_id                  = data.azurerm_client_config.current.tenant_id
    sku_name                   = var.key_vault_sku_name
    soft_delete_retention_days = var.key_vault_soft_delete_retention_days
    rbac_authorization_enabled = false

    depends_on = [
        azurerm_logic_app_standard.lapp_workflow2_lapp1
    ]

  access_policy {
    tenant_id           = data.azurerm_client_config.current.tenant_id
    object_id           = azurerm_logic_app_standard.lapp_workflow2_lapp1.identity[0].principal_id
    secret_permissions  = var.key_vault_secret_permissions
  }
}

/*resource "azurerm_storage_share_directory" "workflow2_create_directory" {
  name              = "site/wwwroot/workflow2"
  storage_share_url = "https://saworkflow2sa12345.file.core.windows.net/lapp-workflow2-lapp1-content"
}

resource "azurerm_storage_share_file" "workflow2_upload_file" {
  name              = "workflow2.json"
  storage_share_url = "https://saworkflow2sa12345.file.core.windows.net/lapp-workflow2-lapp1-content"
  path              = "site/wwwroot/workflow2"
  source            = "C:/Users/Sunam Debnath/Downloads/workflow.json"
}
*/
