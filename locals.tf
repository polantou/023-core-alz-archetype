locals {
  tags = {
    ApplicationID      = "Landing zone"
    DataClassification = "Highly confidential"
    Criticality        = "Mission-critical"
    Environment        = "Core AL Prod"
    BusinessUnit       = "Corp"
    OpsCommitment      = "Platform Operations"
    OpsTeam            = "Infrastructure"
    DeploymentMethod   = "Iac"
    DeploymentContact  = "xsalon@tipsport.cz"
    Team               = "Team"
  }

  default_location = "northeurope"
  primary_region   = "westeurope"
  secondary_region = "northeurope"

  list_of_allowed_locations = [
    "swedencentral",
    "northeurope",
    "westeurope",
    "global"
  ]

  private_link_private_dns_zones_rg_name = "rg-global-001"
  core_subscription_id                   = "50a6c816-ee84-48bd-9ebd-3450d3c8b85d"
  #test
}