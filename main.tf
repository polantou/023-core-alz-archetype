module "avm_ptn_alz" {
  source  = "Azure/avm-ptn-alz/azurerm"
  version = "0.23.0"

  enable_telemetry   = false
  architecture_name  = "alz_core"
  location           = "northeurope"
  parent_resource_id = data.azapi_client_config.current.tenant_id

  management_group_hierarchy_settings = {
    default_management_group_name            = "mg-quarantine"
    require_authorization_for_group_creation = true
    update_existing                          = false
  }

  policy_assignments_to_modify = {
    mg-core       = local.intermediate_root_custom.policy_assignments_to_modify
    mg-quarantine = local.quarantine.policy_assignments_to_modify
  }
}