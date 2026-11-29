variable "diagnostics_log_analytics_workspace_id" {
  type        = string
  nullable    = false
  description = "Resource ID of the Log Analytics workspace that receives mg-core diagnostic logs."
}

locals {
  intermediate_root_custom = {
    policy_assignments_to_modify = {
      policy_assignments = {
        Deny-Resource-Locations = {
          enforcement_mode = "Default"
          parameters = {
            effect = jsonencode(
              {
                value = "Deny"
              }
            )
            listOfAllowedLocations = jsonencode(
              {
                value = local.list_of_allowed_locations
              }
            )
          }
        }
        # Resource Group and Resource locations should match
        Audit-ResourceRGLocation = {
          enforcement_mode = "DoNotEnforce"
        }
        # Audit virtual machines for Trusted Launch support
        Audit-TrustedLaunch = {
          enforcement_mode = "Default"
        }
        # Unused resources driving cost should be avoided
        Audit-UnusedResources = {
          enforcement_mode = "Default"
        }
        # Resources should be Zone Resilient
        Audit-ZoneResiliency = {
          enforcement_mode = "Default"
        }
        # Deny the deployment of classic resources
        Deny-Classic-Resources = {
          enforcement_mode = "Default"
        }
        # Deny virtual machines and virtual machine scale sets that do not use managed disk
        Deny-UnmanagedDisk = {
          enforcement_mode = "Default"
        }
        # Microsoft Cloud Security Benchmark
        Deploy-ASC-Monitoring = {
          enforcement_mode = "Default"
        }
        # Configure Azure Activity logs to stream to specified Log Analytics workspace
        /*         Deploy-AzActivity-Log = {
          enforcement_mode = "Default"
          parameters = {
            # Deploy-AzActivity-Log - Log Analytics workspace resource ID
            logAnalytics = jsonencode(
              {
                value = local.log_analytics_workspace_resource_id
              }
            )
          }
        } */
        Deploy-Diag-LogsCat = {
          enforcement_mode = "Default"
          parameters = {
            effect                = jsonencode({ value = "DeployIfNotExists" })
            diagnosticSettingName = jsonencode({ value = "setByPolicy-LogAnalytics" })
            resourceLocationList  = jsonencode({ value = ["*"] })
            logAnalytics          = jsonencode({ value = var.diagnostics_log_analytics_workspace_id })
            resourceTypeList = jsonencode({ value = [
              "microsoft.aad/domainservices",
              "microsoft.agfoodplatform/farmbeats",
              "microsoft.analysisservices/servers",
              "microsoft.apimanagement/service",
              "microsoft.app/managedenvironments",
              "microsoft.appconfiguration/configurationstores",
              "microsoft.appplatform/spring",
              "microsoft.attestation/attestationproviders",
              "microsoft.automation/automationaccounts",
              "microsoft.autonomousdevelopmentplatform/workspaces",
              "microsoft.avs/privateclouds",
              "microsoft.azureplaywrightservice/accounts",
              "microsoft.azuresphere/catalogs",
              "microsoft.batch/batchaccounts",
              "microsoft.botservice/botservices",
              "microsoft.cache/redis",
              "microsoft.cache/redisenterprise/databases",
              "microsoft.cdn/cdnwebapplicationfirewallpolicies",
              "microsoft.cdn/profiles",
              "microsoft.cdn/profiles/endpoints",
              "microsoft.chaos/experiments",
              "microsoft.classicnetwork/networksecuritygroups",
              "microsoft.cloudtest/hostedpools",
              "microsoft.codesigning/codesigningaccounts",
              "microsoft.cognitiveservices/accounts",
              "microsoft.communication/communicationservices",
              "microsoft.community/communitytrainings",
              "microsoft.confidentialledger/managedccfs",
              "microsoft.connectedcache/enterprisemcccustomers",
              "microsoft.connectedcache/ispcustomers",
              "microsoft.containerinstance/containergroups",
              "microsoft.containerregistry/registries",
              "microsoft.d365customerinsights/instances",
              "microsoft.dashboard/grafana",
              "microsoft.databricks/workspaces",
              "microsoft.datafactory/factories",
              "microsoft.datalakeanalytics/accounts",
              "microsoft.datalakestore/accounts",
              "microsoft.dataprotection/backupvaults",
              "microsoft.datashare/accounts",
              "microsoft.dbformariadb/servers",
              "microsoft.dbformysql/flexibleservers",
              "microsoft.dbformysql/servers",
              "microsoft.dbforpostgresql/flexibleservers",
              "microsoft.dbforpostgresql/servergroupsv2",
              "microsoft.dbforpostgresql/servers",
              "microsoft.desktopvirtualization/applicationgroups",
              "microsoft.desktopvirtualization/hostpools",
              "microsoft.desktopvirtualization/scalingplans",
              "microsoft.desktopvirtualization/workspaces",
              "microsoft.devcenter/devcenters",
              "microsoft.devices/iothubs",
              "microsoft.devices/provisioningservices",
              "microsoft.digitaltwins/digitaltwinsinstances",
              "microsoft.documentdb/cassandraclusters",
              "microsoft.documentdb/databaseaccounts",
              "microsoft.documentdb/mongoclusters",
              "microsoft.eventgrid/domains",
              "microsoft.eventgrid/partnernamespaces",
              "microsoft.eventgrid/partnertopics",
              "microsoft.eventgrid/systemtopics",
              "microsoft.eventgrid/topics",
              "microsoft.eventhub/namespaces",
              "microsoft.experimentation/experimentworkspaces",
              "microsoft.healthcareapis/services",
              "microsoft.healthcareapis/workspaces/dicomservices",
              "microsoft.healthcareapis/workspaces/fhirservices",
              "microsoft.healthcareapis/workspaces/iotconnectors",
              "microsoft.insights/autoscalesettings",
              "microsoft.insights/components",
              "microsoft.insights/datacollectionrules",
              "microsoft.keyvault/managedhsms",
              "microsoft.keyvault/vaults",
              "microsoft.kusto/clusters",
              "microsoft.loadtestservice/loadtests",
              "microsoft.logic/integrationaccounts",
              "microsoft.logic/workflows",
              "microsoft.machinelearningservices/registries",
              "microsoft.machinelearningservices/workspaces",
              "microsoft.machinelearningservices/workspaces/onlineendpoints",
              "microsoft.managednetworkfabric/networkdevices",
              "microsoft.media/mediaservices",
              "microsoft.media/videoanalyzers",
              "microsoft.media/mediaservices/liveevents",
              "microsoft.media/mediaservices/streamingendpoints",
              "microsoft.netapp/netappaccounts/capacitypools/volumes",
              "microsoft.network/applicationgateways",
              "microsoft.network/azurefirewalls",
              "microsoft.network/bastionhosts",
              "microsoft.network/dnsresolverpolicies",
              "microsoft.network/expressroutecircuits",
              "microsoft.network/frontdoors",
              "microsoft.network/loadbalancers",
              "microsoft.network/networkmanagers",
              "microsoft.network/networkmanagers/ipampools",
              "microsoft.network/networksecuritygroups",
              "microsoft.network/networksecurityperimeters",
              "microsoft.network/p2svpngateways",
              "microsoft.network/publicipaddresses",
              "microsoft.network/publicipprefixes",
              "microsoft.network/trafficmanagerprofiles",
              "microsoft.network/virtualnetworkgateways",
              "microsoft.network/virtualnetworks",
              "microsoft.network/vpngateways",
              "microsoft.networkanalytics/dataproducts",
              "microsoft.networkcloud/baremetalmachines",
              "microsoft.networkcloud/clusters",
              "microsoft.networkcloud/storageappliances",
              "microsoft.networkfunction/azuretrafficcollectors",
              "microsoft.notificationhubs/namespaces",
              "microsoft.notificationhubs/namespaces/notificationhubs",
              "microsoft.openenergyplatform/energyservices",
              "microsoft.operationalinsights/workspaces",
              "microsoft.powerbi/tenants/workspaces",
              "microsoft.powerbidedicated/capacities",
              "microsoft.purview/accounts",
              "microsoft.recoveryservices/vaults",
              "microsoft.relay/namespaces",
              "microsoft.search/searchservices",
              "microsoft.servicebus/namespaces",
              "microsoft.servicenetworking/trafficcontrollers",
              "microsoft.signalrservice/signalr",
              "microsoft.signalrservice/webpubsub",
              "microsoft.sql/managedinstances",
              "microsoft.sql/managedinstances/databases",
              "microsoft.sql/servers/databases",
              "microsoft.storagecache/caches",
              "microsoft.storagemover/storagemovers",
              "microsoft.streamanalytics/streamingjobs",
              "microsoft.synapse/workspaces",
              "microsoft.synapse/workspaces/bigdatapools",
              "microsoft.synapse/workspaces/kustopools",
              "microsoft.synapse/workspaces/scopepools",
              "microsoft.synapse/workspaces/sqlpools",
              "microsoft.timeseriesinsights/environments",
              "microsoft.timeseriesinsights/environments/eventsources",
              "microsoft.videoindexer/accounts",
              "microsoft.web/hostingenvironments",
              "microsoft.workloads/sapvirtualinstances",
            ] })
          }
        }
        # Microsoft Cloud Security Benchmark v2
        Deploy-MCSB2-Monitoring = {
          enforcement_mode = "Default"
        }
        # [Preview]: Deploy Microsoft Defender for Endpoint agent
        Deploy-MDEndpoints = {
          enforcement_mode = "Default"
          parameters = {
            # Deploy-MDEndpoints - Linux Arc agent deployment effect
            microsoftDefenderForEndpointLinuxArcAgentDeployEffect = jsonencode(
              {
                value = "Disabled" #changed
              }
            )
            # Deploy-MDEndpoints - Linux VM agent deployment effect
            microsoftDefenderForEndpointLinuxVmAgentDeployEffect = jsonencode(
              {
                value = "AuditIfNotExists"
              }
            )
            # Deploy-MDEndpoints - Windows Arc agent deployment effect
            microsoftDefenderForEndpointWindowsArcAgentDeployEffect = jsonencode(
              {
                value = "AuditIfNotExists"
              }
            )
            # Deploy-MDEndpoints - Windows VM agent deployment effect
            microsoftDefenderForEndpointWindowsVmAgentDeployEffect = jsonencode(
              {
                value = "AuditIfNotExists"
              }
            )
          }
        }
        # Configure multiple Microsoft Defender for Endpoint integration settings with Microsoft Defender for Cloud
        Deploy-MDEndpointsAMA = {
          enforcement_mode = "Default"
          parameters       = null
        }
        # Deploy Microsoft Defender for Cloud configuration
        Deploy-MDFC-Config-H224 = {
          enforcement_mode = "Default"
          parameters = {
            # Deploy-MDFC-Config_20240319 - ASC export resource group location
            ascExportResourceGroupLocation = jsonencode(
              {
                value = local.default_location
              }
            )
            # Deploy-MDFC-Config_20240319 - ASC export resource group name
            /*             ascExportResourceGroupName = jsonencode(
              {
                value = local.log_analytics_workspace_rg_name
              }
            ) */
            # Deploy-MDFC-Config_20240319 - Security contact email address
            /*             emailSecurityContact = jsonencode(
              {
                value = local.security_contacts
              }
            ) */
            # Deploy-MDFC-Config_20240319 - Enable ASC for App Services
            enableAscForAppServices = jsonencode(
              {
                value = "DeployIfNotExists"
              }
            )
            # Deploy-MDFC-Config_20240319 - Enable ASC for ARM
            enableAscForArm = jsonencode(
              {
                value = "DeployIfNotExists"
              }
            )
            # Deploy-MDFC-Config_20240319 - Enable ASC for Containers
            enableAscForContainers = jsonencode(
              {
                value = "DeployIfNotExists"
              }
            )
            # Deploy-MDFC-Config_20240319 - Enable ASC for Cosmos DBs
            enableAscForCosmosDbs = jsonencode(
              {
                value = "DeployIfNotExists"
              }
            )
            # Deploy-MDFC-Config_20240319 - Enable ASC for CSPM
            enableAscForCspm = jsonencode(
              {
                value = "DeployIfNotExists"
              }
            )
            # Deploy-MDFC-Config_20240319 - Enable ASC for Key Vault
            enableAscForKeyVault = jsonencode(
              {
                value = "DeployIfNotExists"
              }
            )
            # Deploy-MDFC-Config_20240319 - Enable ASC for OSS DB
            enableAscForOssDb = jsonencode(
              {
                value = "DeployIfNotExists"
              }
            )
            # Deploy-MDFC-Config_20240319 - Enable ASC for Servers
            enableAscForServers = jsonencode(
              {
                value = "DeployIfNotExists"
              }
            )
            # Deploy-MDFC-Config_20240319 - Enable ASC for Servers vulnerability assessments
            enableAscForServersVulnerabilityAssessments = jsonencode(
              {
                value = "DeployIfNotExists"
              }
            )
            # Deploy-MDFC-Config_20240319 - Enable ASC for SQL
            enableAscForSql = jsonencode(
              {
                value = "DeployIfNotExists"
              }
            )
            # Deploy-MDFC-Config_20240319 - Enable ASC for SQL on VM
            enableAscForSqlOnVm = jsonencode(
              {
                value = "DeployIfNotExists"
              }
            )
            # Deploy-MDFC-Config_20240319 - Enable ASC for Storage
            enableAscForStorage = jsonencode(
              {
                value = "DeployIfNotExists"
              }
            )
            # Deploy-MDFC-Config_20240319 - Log Analytics workspace resource ID
            /*             logAnalytics = jsonencode(
              {
                value = local.log_analytics_workspace_resource_id
              }
            ) */
            # Deploy-MDFC-Config_20240319 - Vulnerability assessment provider
            vulnerabilityAssessmentProvider = jsonencode(
              {
                value = "default"
              }
            )
          }
        }
        # Configure Advanced Threat Protection to be enabled on open-source relational databases
        Deploy-MDFC-OssDb = {
          enforcement_mode = "Default"
          parameters       = null
        }
        # Configure Azure Defender to be enabled on SQL Servers and SQL Managed Instances
        Deploy-MDFC-SqlAtp = {
          enforcement_mode = "Default"
          parameters       = null
        }
        # Configure subscriptions to enable service health alert monitoring rule
        Deploy-SvcHealth-BuiltIn = {
          enforcement_mode = "Default"
          parameters       = null
        }
        # Enforce Azure Compute Security Baseline compliance auditing
        Enforce-ACSB = {
          enforcement_mode = "Default"
          parameters       = null
        }
        #Inherit TAG from RG if not exists - ApplicationID
        TAG-RG-ApplicationID = {
          enforcement_mode = "DoNotEnforce"
          parameters = {
            # TAG-RG-ApplicationID - Tag name to inherit from resource group
            tagName = jsonencode(
              {
                value = "ApplicationID"
              }
            )
          }
        }
        # Inherit TAG from RG if not exists - BusinessUnit
        TAG-RG-BusinessUnit = {
          enforcement_mode = "DoNotEnforce"
          parameters = {
            # TAG-RG-BusinessUnit - Tag name to inherit from resource group
            tagName = jsonencode(
              {
                value = "BusinessUnit"
              }
            )
          }
        }
        # Inherit TAG from RG if not exists - Criticality
        TAG-RG-Criticality = {
          enforcement_mode = "DoNotEnforce"
          parameters = {
            # TAG-RG-Criticality - Tag name to inherit from resource group
            tagName = jsonencode(
              {
                value = "Criticality"
              }
            )
          }
        }
        # Inherit TAG from RG if not exists - DataClassification
        TAG-RG-DataClass = {
          enforcement_mode = "DoNotEnforce"
          parameters = {
            # TAG-RG-DataClass - Tag name to inherit from resource group
            tagName = jsonencode(
              {
                value = "DataClassification"
              }
            )
          }
        }
        # Inherit TAG from RG if not exists - DeploymentContact
        TAG-RG-DeploymentContact = {
          enforcement_mode = "DoNotEnforce"
          parameters = {
            # TAG-RG-DeploymentContact - Tag name to inherit from resource group
            tagName = jsonencode(
              {
                value = "DeploymentContact"
              }
            )
          }
        }
        # Inherit TAG from RG if not exists - DeploymentMethod
        TAG-RG-DeploymentMethod = {
          enforcement_mode = "DoNotEnforce"
          parameters = {
            # TAG-RG-DeploymentMethod - Tag name to inherit from resource group
            tagName = jsonencode(
              {
                value = "DeploymentMethod"
              }
            )
          }
        }
        # Inherit TAG from RG if not exists - OpsCommitment
        TAG-RG-OpsCommitment = {
          enforcement_mode = "DoNotEnforce"
          parameters = {
            # TAG-RG-OpsCommitment - Tag name to inherit from resource group
            tagName = jsonencode(
              {
                value = "OpsCommitment"
              }
            )
          }
        }
        # Inherit TAG from RG if not exists - OpsTeam
        TAG-RG-OpsTeam = {
          enforcement_mode = "DoNotEnforce"
          parameters = {
            # TAG-RG-OpsTeam - Tag name to inherit from resource group
            tagName = jsonencode(
              {
                value = "OpsTeam"
              }
            )
          }
        }
        # Inherit TAG from RG if not exists - Team
        TAG-RG-Team = {
          enforcement_mode = "DoNotEnforce"
          parameters = {
            # TAG-RG-Team - Tag name to inherit from resource group
            tagName = jsonencode(
              {
                value = "Team"
              }
            )
          }
        }


        ##

        Enforce-GR-APIM0 = {
          enforcement_mode = "Default"
          parameters = {
            # Policy Assignment: Enforce-GR-APIM0
            # Enforce recommended guardrails for API Management  
            apiSubscriptionScope           = jsonencode({ value = "Deny" })
            apimApiBackendCertValidation   = jsonencode({ value = "Deny" })
            apimCallApiAuthn               = jsonencode({ value = "Deny" })
            apimDirectApiEndpoint          = jsonencode({ value = "Deny" })
            apimDisablePublicNetworkAccess = jsonencode({ value = "DeployIfNotExists" })
            apimEncryptedProtocols         = jsonencode({ value = "Deny" })
            apimSecrets                    = jsonencode({ value = "Deny" })
            apimSkuVnet                    = jsonencode({ value = "Deny" })
            apimTls                        = jsonencode({ value = "Deny" })
            apimVnetUsage                  = jsonencode({ value = "Deny" })
            minimumApiVersion              = jsonencode({ value = "Deny" })

          }
        }
        Enforce-GR-AppServices0 = {
          enforcement_mode = "Default"
          parameters = {
            appServiceAppHttps                        = jsonencode({ value = "Disabled" }) # Was modify, must be disabled to get predictable results
            appServiceAppModifyPublicNetworkAccess    = jsonencode({ value = "Disabled" }) # Was modify, must be disabled to get predictable results
            appServiceAppSlotsRemoteDebugging         = jsonencode({ value = "DeployIfNotExists" })
            appServiceAppsModifyPublicNetworkAccess   = jsonencode({ value = "Disabled" }) # Was modify, must be disabled to get predictable results
            appServiceAppsRemoteDebugging             = jsonencode({ value = "DeployIfNotExists" })
            appServiceAppsRfc                         = jsonencode({ value = "Deny" })
            appServiceAppsVnetRouting                 = jsonencode({ value = "Deny" })
            appServiceByoc                            = jsonencode({ value = "Deny" })
            appServiceDisableLocalAuth                = jsonencode({ value = "DeployIfNotExists" })
            appServiceDisableLocalAuthFtp             = jsonencode({ value = "DeployIfNotExists" })
            appServiceEnvLatestVersion                = jsonencode({ value = "Deny" })
            appServiceRfc                             = jsonencode({ value = "Deny" })
            appServiceRouting                         = jsonencode({ value = "Deny" })
            appServiceScmAuth                         = jsonencode({ value = "DeployIfNotExists" })
            appServiceSkuPl                           = jsonencode({ value = "Deny" })
            functionAppDebugging                      = jsonencode({ value = "DeployIfNotExists" })
            functionAppSlotsModifyHttps               = jsonencode({ value = "Disabled" }) # Was modify, must be disabled to get predictable results
            functionAppSlotsModifyPublicNetworkAccess = jsonencode({ value = "Disabled" }) # Was modify, must be disabled to get predictable results

          }
        }
        Enforce-GR-Automation0 = {
          enforcement_mode = "Default"
          parameters = {
            aaLocalAuth                 = jsonencode({ value = "Deny" })
            aaManagedIdentity           = jsonencode({ value = "Audit" })
            aaModifyLocalAuth           = jsonencode({ value = "Disabled" }) # Was modify, must be disabled to get predictable results
            aaModifyPublicNetworkAccess = jsonencode({ value = "Disabled" }) # Was modify, must be disabled to get predictable results
            aaVariablesEncryption       = jsonencode({ value = "Deny" })
          }
        }
        Enforce-GR-BotService0 = {
          enforcement_mode = "Default"
          parameters = {
            botServiceIsolatedMode = jsonencode({ value = "Deny" })
            botServiceLocalAuth    = jsonencode({ value = "Deny" })
            botServicePrivateLink  = jsonencode({ value = "Audit" })
            botServiceValidUri     = jsonencode({ value = "Deny" })

          }
        }
        Enforce-GR-CogServ0 = {
          enforcement_mode = "Default"
          parameters = {
            # Policy Assignment: Enforce-GR-CogServ0
            # Enforce recommended guardrails for Cognitive Services  
            cognitiveSearchLocalAuth                   = jsonencode({ value = "Deny" })
            cognitiveSearchSku                         = jsonencode({ value = "Deny" })
            cognitiveServicesCustomerStorage           = jsonencode({ value = "Deny" })
            cognitiveServicesLocalAuth                 = jsonencode({ value = "Disabled" }) # Was modify, must be disabled to get predictable results
            cognitiveServicesManagedIdentity           = jsonencode({ value = "Deny" })
            cognitiveServicesModifyPublicNetworkAccess = jsonencode({ value = "Disabled" }) # Was modify, must be disabled to get predictable results
            cognitiveServicesResourceLogs              = jsonencode({ value = "AuditIfNotExists" })
            modifyCognitiveSearchLocalAuth             = jsonencode({ value = "Disabled" }) # Was modify, must be disabled to get predictable results
            modifyCognitiveSearchPublicEndpoint        = jsonencode({ value = "Disabled" }) # Was modify, must be disabled to get predictable results

          }
        }
        Enforce-GR-Compute0 = {
          enforcement_mode = "Default"
          parameters = {
            # Policy Assignment: Enforce-GR-Compute0
            # Enforce recommended guardrails for Compute  
            autoHotPatch            = jsonencode({ value = "Deny" })
            diskDoubleEncryption    = jsonencode({ value = "Deny" })
            vmAndVmssEncryptionHost = jsonencode({ value = "Deny" })

          }
        }
        Enforce-GR-ContApps0 = {
          enforcement_mode = "Default"
          parameters = {
            # Policy Assignment: Enforce-GR-ContApps0
            # Enforce recommended guardrails for Container Apps  
            containerAppsManagedIdentity = jsonencode({ value = "Deny" })
            containerAppsVnetInjection   = jsonencode({ value = "Deny" })

          }
        }
        Enforce-GR-ContInst0 = {
          enforcement_mode = "Default"
          parameters = {
            # Policy Assignment: Enforce-GR-ContInst0
            # Enforce recommended guardrails for Container Instance  
            containerInstanceVnet = jsonencode({ value = "Deny" })

          }
        }
        Enforce-GR-ContReg0 = {
          enforcement_mode = "Default"
          parameters = {
            # Policy Assignment: Enforce-GR-ContReg0
            # Enforce recommended guardrails for Container try  
            containerRegistryAnAuth                    = jsonencode({ value = "Deny" })
            containerRegistryLocalAuth                 = jsonencode({ value = "Deny" })
            containerRegistryModifyAnAuth              = jsonencode({ value = "Disabled" }) # Was modify, must be disabled to get predictable results
            containerRegistryModifyArmAudience         = jsonencode({ value = "Disabled" }) # Was modify, must be disabled to get predictable results
            containerRegistryModifyLocalAuth           = jsonencode({ value = "Disabled" }) # Was modify, must be disabled to get predictable results
            containerRegistryModifyPublicNetworkAccess = jsonencode({ value = "Disabled" }) # Was modify, must be disabled to get predictable results
            containerRegistryModifyRepositoryToken     = jsonencode({ value = "Disabled" }) # Was modify, must be disabled to get predictable results
            containerRegistryRepositoryToken           = jsonencode({ value = "Deny" })
            containerRegistryExports                   = jsonencode({ value = "Audit" })
            containerRegistrySkuPrivateLink            = jsonencode({ value = "Audit" })
            containerRegistryUnrestrictedNetworkAccess = jsonencode({ value = "Audit" })
            containerRegistryArmAudience               = jsonencode({ value = "Audit" })

          }
        }
        Enforce-GR-CosmosDb0 = {
          enforcement_mode = "Default"
          parameters = {
            # Policy Assignment: Enforce-GR-CosmosDb0
            # Enforce recommended guardrails for Cosmos DB  
            cosmosDbAtp                = jsonencode({ value = "DeployIfNotExists" })
            cosmosDbFwRules            = jsonencode({ value = "Deny" })
            cosmosDbLocalAuth          = jsonencode({ value = "Deny" })
            cosmosDbModifyLocalAuth    = jsonencode({ value = "Disabled" }) # Was modify, must be disabled to get predictable results
            cosmosDbModifyPublicAccess = jsonencode({ value = "Disabled" }) # Was modify, must be disabled to get predictable results

          }
        }
        Enforce-GR-DataExpl0 = {
          enforcement_mode = "Default"
          parameters = {
            # Policy Assignment: Enforce-GR-DataExpl0
            # Enforce recommended guardrails for Data Explorer  
            adxDoubleEncryption          = jsonencode({ value = "Deny" })
            adxEncryption                = jsonencode({ value = "Deny" })
            adxModifyPublicNetworkAccess = jsonencode({ value = "Disabled" }) # Was modify, must be disabled to get predictable results
            adxSku                       = jsonencode({ value = "Deny" })

          }
        }
        Enforce-GR-DataFactory0 = {
          enforcement_mode = "Default"
          parameters = {
            # Policy Assignment: Enforce-GR-DataFactory0
            # Enforce recommended guardrails for Data Factory  
            adfGit                       = jsonencode({ value = "Deny" })
            adfLinkedServiceKeyVault     = jsonencode({ value = "Deny" })
            adfManagedIdentity           = jsonencode({ value = "Deny" })
            adfModifyPublicNetworkAccess = jsonencode({ value = "Disabled" }) # Was modify, must be disabled to get predictable results
            adfSqlIntegration            = jsonencode({ value = "Deny" })

          }
        }
        Enforce-GR-EventGrid0 = {
          enforcement_mode = "Default"
          parameters = {
            # Policy Assignment: Enforce-GR-EventGrid0
            # Enforce recommended guardrails for Event Grid  
            eventGridDomainModifyLocalAuth           = jsonencode({ value = "Disabled" }) # Was modify, must be disabled to get predictable results
            eventGridDomainModifyPublicNetworkAccess = jsonencode({ value = "Disabled" }) # Was modify, must be disabled to get predictable results
            eventGridLocalAuth                       = jsonencode({ value = "Deny" })
            eventGridPartnerNamespaceLocalAuth       = jsonencode({ value = "Deny" })
            eventGridPartnerNamespaceModifyLocalAuth = jsonencode({ value = "Disabled" }) # Was modify, must be disabled to get predictable results
            eventGridTopicLocalAuth                  = jsonencode({ value = "Deny" })
            eventGridTopicModifyLocalAuth            = jsonencode({ value = "Disabled" }) # Was modify, must be disabled to get predictable results
            eventGridTopicModifyPublicNetworkAccess  = jsonencode({ value = "Disabled" }) # Was modify, must be disabled to get predictable results

          }
        }
        Enforce-GR-EventHub0 = {
          enforcement_mode = "Default"
          parameters = {
            # Policy Assignment: Enforce-GR-EventHub0
            # Enforce recommended guardrails for Event Hub  
            eventHubAuthRules                  = jsonencode({ value = "Deny" })
            eventHubNamespacesDoubleEncryption = jsonencode({ value = "Deny" })
            eventHubNamespacesLocalAuth        = jsonencode({ value = "Deny" })
            eventHubNamespacesModifyLocalAuth  = jsonencode({ value = "Disabled" }) # Was modify, must be disabled to get predictable results

          }
        }
        Enforce-GR-KeyVault = {
          enforcement_mode = "Default"
          parameters = {
            # Policy Assignment: Enforce-GR-KeyVault
            # Enforce recommended guardrails for Azure Key Vault  
            effectKvCertLifetime                                         = jsonencode({ value = "Audit" })
            effectKvFirewallEnabled                                      = jsonencode({ value = "Audit" })
            effectKvKeysExpire                                           = jsonencode({ value = "Audit" })
            effectKvKeysLifetime                                         = jsonencode({ value = "Audit" })
            effectKvPurgeProtection                                      = jsonencode({ value = "Deny" })
            effectKvSecretsExpire                                        = jsonencode({ value = "Audit" })
            effectKvSecretsLifetime                                      = jsonencode({ value = "Audit" })
            effectKvSoftDelete                                           = jsonencode({ value = "Deny" })
            keyVaultArmRbac                                              = jsonencode({ value = "Deny" })
            keyVaultCertKeyTypes                                         = jsonencode({ value = "Deny" })
            keyVaultCertValidPeriod                                      = jsonencode({ value = 12 })
            keyVaultCertificateNotExpireWithinSpecifiedNumberOfDays      = jsonencode({ value = "Deny" })
            keyVaultCertificateNotExpireWithinSpecifiedNumberOfDaysValue = jsonencode({ value = 90 })
            keyVaultCertificatesPeriod                                   = jsonencode({ value = "Disabled" })
            keyVaultCheckMinimumRSACertificateSize                       = jsonencode({ value = "Deny" })
            keyVaultCheckMinimumRSAKeySize                               = jsonencode({ value = "Deny" })
            keyVaultCryptographicType                                    = jsonencode({ value = "Deny" })
            keyVaultEllipticCurve                                        = jsonencode({ value = "Deny" })
            keyVaultHsmCurveNames                                        = jsonencode({ value = "Deny" })
            keyVaultHsmCurveNamesValue                                   = jsonencode({ value = ["P-256", "P-256K", "P-384", "P-521"] })
            keyVaultHsmKeysExpiration                                    = jsonencode({ value = "Deny" })
            keyVaultHsmMinimumDaysBeforeExpiration                       = jsonencode({ value = "Deny" })
            keyVaultHsmMinimumDaysBeforeExpirationValue                  = jsonencode({ value = 90 })
            keyVaultHsmPurgeProtection                                   = jsonencode({ value = "Deny" })
            keyVaultIntegratedCa                                         = jsonencode({ value = "Deny" })
            keyVaultIntegratedCaValue                                    = jsonencode({ value = ["DigiCert", "GlobalSign"] })
            keyVaultManagedHsmCheckMinimumRSAKeySize                     = jsonencode({ value = "Deny" })
            keyVaultManagedHsmMinimumRSAKeySizeValue                     = jsonencode({ value = 2048 })
            keyVaultMinimumRSACertificateSizeValue                       = jsonencode({ value = 2048 })
            keyVaultMinimumRSAKeySizeValue                               = jsonencode({ value = 2048 })
            keyVaultNonIntegratedCa                                      = jsonencode({ value = "Disabled" })
            keyVaultNonIntegratedCaValue                                 = jsonencode({ value = "" })
            keyVaultSecretContentType                                    = jsonencode({ value = "Deny" })
            keysActive                                                   = jsonencode({ value = "Disabled" })
            keysActiveInDays                                             = jsonencode({ value = 90 })
            keysCurveNames                                               = jsonencode({ value = "Deny" })
            keysValidPeriod                                              = jsonencode({ value = "Disabled" })
            keysValidityInDays                                           = jsonencode({ value = 90 })
            maximumCertLifePercentageLife                                = jsonencode({ value = 80 })
            minimumCertLifeDaysBeforeExpiry                              = jsonencode({ value = 90 })

            minimumKeysLifeDaysBeforeExpiry    = jsonencode({ value = 90 })
            minimumSecretsLifeDaysBeforeExpiry = jsonencode({ value = 90 })

            secretsActive         = jsonencode({ value = "Disabled" })
            secretsActiveInDays   = jsonencode({ value = 90 })
            secretsValidPeriod    = jsonencode({ value = "Deny" })
            secretsValidityInDays = jsonencode({ value = 90 })

          }
        }
        Enforce-GR-KeyVaultSup0 = {
          enforcement_mode = "Default"
          parameters = {
            # Policy Assignment: Enforce-GR-KeyVaultSup0
            # Enforce recommended guardrails for Key Vault Supplementary  
            keyVaultManagedHsmDisablePublicNetworkModify = jsonencode({ value = "Disabled" }) # Was modify, must be disabled to get predictable results
            keyVaultModifyFw                             = jsonencode({ value = "Disabled" }) # Was modify, must be disabled to get predictable results

          }
        }
        Enforce-GR-Kubernetes0 = {
          enforcement_mode = "Default"
          parameters = {
            # Policy Assignment: Enforce-GR-Kubernetes0
            # Enforce recommended guardrails for Kubernetes  
            aksAllowedCapabilities           = jsonencode({ value = "Deny" })
            aksCni                           = jsonencode({ value = "Audit" })
            aksCommandInvoke                 = jsonencode({ value = "DeployIfNotExists" })
            aksDefaultNamespace              = jsonencode({ value = "Deny" })
            aksInternalLb                    = jsonencode({ value = "Deny" })
            aksKms                           = jsonencode({ value = "Audit" })
            aksKubenetEffect                 = jsonencode({ value = "Audit" })
            aksLocalAuth                     = jsonencode({ value = "Deny" })
            aksNakedPods                     = jsonencode({ value = "Deny" })
            aksPolicy                        = jsonencode({ value = "DeployIfNotExists" })
            aksPrivContainers                = jsonencode({ value = "Deny" })
            aksPrivEscalation                = jsonencode({ value = "Deny" })
            aksPrivateCluster                = jsonencode({ value = "Deny" })
            aksReadinessOrLivenessProbes     = jsonencode({ value = "Deny" })
            aksShareHostProcessAndNamespace  = jsonencode({ value = "Deny" })
            aksTempDisk                      = jsonencode({ value = "Deny" })
            aksWindowsContainerAdministrator = jsonencode({ value = "Deny" })

          }
        }
        Enforce-GR-MachLearn0 = {
          enforcement_mode = "Default"
          parameters = {
            # Policy Assignment: Enforce-GR-MachLearn0
            # Enforce recommended guardrails for Machine Learning  
            mlAllowedModule             = jsonencode({ value = "enforceSetting" })
            mlAllowedPython             = jsonencode({ value = "enforceSetting" })
            mlAllowedRegistries         = jsonencode({ value = "enforceSetting" })
            mlAllowedRegistryDeploy     = jsonencode({ value = "Deny" })
            mlIdleShutdown              = jsonencode({ value = "Deny" })
            mlLegacyMode                = jsonencode({ value = "Deny" })
            mlLocalAuth                 = jsonencode({ value = "Deny" })
            mlModifyLocalAuth           = jsonencode({ value = "Disabled" }) # Was modify, must be disabled to get predictable results
            mlModifyPublicNetworkAccess = jsonencode({ value = "Disabled" }) # Was modify, must be disabled to get predictable results
            mlOutdatedOS                = jsonencode({ value = "Audit" })
            mlPrivateLink               = jsonencode({ value = "Audit" })
            mlResourceLogs              = jsonencode({ value = "AuditIfNotExists" })
            mlUserAssignedIdentity      = jsonencode({ value = "Deny" })
            mlVirtualNetwork            = jsonencode({ value = "Audit" })

          }
        }
        Enforce-GR-MySQL0 = {
          enforcement_mode = "Default"
          parameters = {
            # Policy Assignment: Enforce-GR-MySQL0
            # Enforce recommended guardrails for MySQL  
            mySqlAdvThreatProtection = jsonencode({ value = "DeployIfNotExists" })
            mySqlInfraEncryption     = jsonencode({ value = "Deny" })

          }
        }
        Enforce-GR-Network0 = {
          enforcement_mode = "Default"
          parameters = {
            # Policy Assignment: Enforce-GR-Network0
            # Enforce recommended guardrails for Network and Networking services  
            # ddosPlanResourceId        = jsonencode({ value = local.ddos_protection_plan })
            appGwTlsVersion           = jsonencode({ value = "Deny" })
            denyMgmtFromInternet      = jsonencode({ value = "Deny" })
            denyMgmtFromInternetPorts = jsonencode({ value = ["22", "3389"] })
            # modifyNsg                             = jsonencode({ value = "Disabled" })
            # modifyNsgRuleAccess                   = jsonencode({ value = "Deny" })
            # modifyNsgRule                         = jsonencode({ value = "Deny any outbound traffic to the Internet" })
            # modifyNsgRuleDestinationAddressPrefix = jsonencode({ value = "Internet" })
            # modifyNsgRuleDestinationPortRange     = jsonencode({ value = "*" })
            # modifyNsgRuleDirection                = jsonencode({ value = "Outbound" })
            # modifyNsgRuleName                     = jsonencode({ value = "DenyAnyInternetOutbound" })
            # modifyNsgRulePriority                 = jsonencode({ value = 1000 })
            # modifyNsgRuleProtocol                 = jsonencode({ value = "*" })
            # modifyNsgRuleSourceAddressPrefix      = jsonencode({ value = "*" })
            # modifyNsgRuleSourcePortRange          = jsonencode({ value = "*" })
            # modifyUdr                             = jsonencode({ value = "Disabled" })
            # modifyUdrAddressPrefix                = jsonencode({ value = "0.0.0.0/0" })
            # modifyUdrNextHopIpAddress             = jsonencode({ value = "" })
            # modifyUdrNextHopType                  = jsonencode({ value = "None" })
            subnetNsg               = jsonencode({ value = "Deny" })
            subnetServiceEndpoint   = jsonencode({ value = "Deny" })
            subnetUdr               = jsonencode({ value = "Deny" })
            vnetModifyDdos          = jsonencode({ value = "Disabled" }) # Was modify, must be disabled to get predictable results
            vpnAzureAD              = jsonencode({ value = "Deny" })
            wafAfdEnabled           = jsonencode({ value = "Deny" })
            wafFwRules              = jsonencode({ value = "Deny" })
            wafMode                 = jsonencode({ value = "Deny" })
            wafModeAppGw            = jsonencode({ value = "Deny" })
            wafModeAppGwRequirement = jsonencode({ value = "Prevention" })
            wafModeRequirement      = jsonencode({ value = "Prevention" })

          }
        }
        Enforce-GR-OpenAI0 = {
          enforcement_mode = "Default"
          parameters = {
            # Policy Assignment: Enforce-GR-OpenAI0
            # Enforce recommended guardrails for OpenAI  
            azureAiDiagSettings                     = jsonencode({ value = "AuditIfNotExists" })
            azureAiDisableLocalKey                  = jsonencode({ value = "DeployIfNotExists" })
            azureAiDisableLocalKey2                 = jsonencode({ value = "DeployIfNotExists" })
            azureAiNetworkAccess                    = jsonencode({ value = "Deny" })
            azureAiPrivateLink                      = jsonencode({ value = "Audit" })
            cognitiveServicesCustomerStorage        = jsonencode({ value = "Deny" })
            cognitiveServicesDisableLocalAuth       = jsonencode({ value = "Deny" })
            cognitiveServicesManagedIdentity        = jsonencode({ value = "Deny" })
            cognitiveServicesModifyDisableLocalAuth = jsonencode({ value = "Disabled" }) # Was modify, must be disabled to get predictable results
            cognitiveServicesNetworkAcls            = jsonencode({ value = "Deny" })
            cognitiveServicesOutboundNetworkAccess  = jsonencode({ value = "Deny" })

          }
        }
        Enforce-GR-PostgreSQL0 = {
          enforcement_mode = "Default"
          parameters = {
            # Policy Assignment: Enforce-GR-PostgreSQL0
            # Enforce recommended guardrails for PostgreSQL  
            postgreSqlAdvThreatProtection = jsonencode({ value = "DeployIfNotExists" })

          }
        }
        Enforce-GR-ServiceBus0 = {
          enforcement_mode = "Default"
          parameters = {
            # Policy Assignment: Enforce-GR-ServiceBus0
            # Enforce recommended guardrails for Service Bus  
            serviceBusAuthzRules             = jsonencode({ value = "Deny" })
            serviceBusDenyDisabledLocalAuth  = jsonencode({ value = "Deny" })
            serviceBusDoubleEncryption       = jsonencode({ value = "Deny" })
            serviceBusModifyDisableLocalAuth = jsonencode({ value = "Disabled" }) # Was modify, must be disabled to get predictable results

          }
        }
        Enforce-GR-SQL0 = {
          enforcement_mode = "Default"
          parameters = {
            # Policy Assignment: Enforce-GR-SQL0
            # Enforce recommended guardrails for SQL  
            modifySqlPublicNetworkAccess = jsonencode({ value = "Disabled" }) # Was modify, must be disabled to get predictable results
            sqlAadOnly                   = jsonencode({ value = "Deny" })
            sqlManagedAadOnly            = jsonencode({ value = "Deny" })
            sqlManagedDefender           = jsonencode({ value = "DeployIfNotExists" })

          }
        }
        Enforce-GR-Storage0 = {
          enforcement_mode = "Default"
          parameters = {
            # Policy Assignment: Enforce-GR-Storage0
            # Enforce recommended guardrails for Storage  
            modifyStorageAccountPublicEndpoint              = jsonencode({ value = "Disabled" }) # Was modify, must be disabled to get predictable results
            modifyStorageFileSyncPublicEndpoint             = jsonencode({ value = "Disabled" }) # Was modify, must be disabled to get predictable results
            storageAccountNetworkRules                      = jsonencode({ value = "Audit" })
            storageAccountRestrictNetworkRules              = jsonencode({ value = "Audit" })
            storageAccountSharedKey                         = jsonencode({ value = "Deny" })
            storageAccountsAllowedCopyScope                 = jsonencode({ value = "AAD" })
            storageAccountsCopyScope                        = jsonencode({ value = "Deny" })
            storageAccountsCrossTenant                      = jsonencode({ value = "Deny" })
            storageAccountsDoubleEncryption                 = jsonencode({ value = "Deny" })
            storageAccountsInfraEncryption                  = jsonencode({ value = "Deny" })
            storageAccountsModifyDisablePublicNetworkAccess = jsonencode({ value = "Disabled" }) # Was modify, must be disabled to get predictable results
            storageAllowedNetworkAclsBypass                 = jsonencode({ value = ["None"] })
            storageClassicToArm                             = jsonencode({ value = "Deny" })
            storageContainerDeleteRetentionPolicy           = jsonencode({ value = "Deny" })
            storageCorsRules                                = jsonencode({ value = "Deny" })
            storageKeysExpiration                           = jsonencode({ value = "Deny" })
            storageLocalUser                                = jsonencode({ value = "Disabled" })
            storageMinContainerDeleteRetentionInDays        = jsonencode({ value = 7 })
            storageNetworkAclsBypass                        = jsonencode({ value = "Deny" })
            storageNetworkAclsVirtualNetworkRules           = jsonencode({ value = "Deny" })
            storageResourceAccessRulesResourceId            = jsonencode({ value = "Deny" })
            storageResourceAccessRulesTenantId              = jsonencode({ value = "Deny" })
            storageServicesEncryption                       = jsonencode({ value = "Audit" })
            storageSftp                                     = jsonencode({ value = "Deny" })
            storageThreatProtection                         = jsonencode({ value = "Disabled" })
          }
        }
        Enforce-GR-Synapse0 = {
          enforcement_mode = "Default"
          parameters = {
            # Policy Assignment: Enforce-GR-Synapse0
            # Enforce recommended guardrails for Synapse  
            synapseAllowedTenantIds          = jsonencode({ value = ["[subscription().tenantId]"] })
            synapseDataTraffic               = jsonencode({ value = "Deny" })
            synapseDefender                  = jsonencode({ value = "DeployIfNotExists" })
            synapseFwRules                   = jsonencode({ value = "Audit" })
            synapseLocalAuth                 = jsonencode({ value = "Deny" })
            synapseManagedVnet               = jsonencode({ value = "Deny" })
            synapseModifyLocalAuth           = jsonencode({ value = "Disabled" }) # Was modify, must be disabled to get predictable results
            synapseModifyPublicNetworkAccess = jsonencode({ value = "Disabled" }) # Was modify, must be disabled to get predictable results
            synapseModifyTlsVersion          = jsonencode({ value = "Disabled" }) # Was modify, must be disabled to get predictable results
            synapseTenants                   = jsonencode({ value = "Deny" })
          }
        }
        Enforce-GR-VirtualDesk0 = {
          enforcement_mode = "Default"
          parameters = {
            # Policy Assignment: Enforce-GR-VirtualDesk0
            # Enforce recommended guardrails for Virtual Desktop  
            avdHostPoolModifyPublicNetworkAccess  = jsonencode({ value = "Disabled" }) # Was modify, must be disabled to get predictable results
            avdWorkspaceModifyPublicNetworkAccess = jsonencode({ value = "Disabled" }) # Was modify, must be disabled to get predictable results

          }
        }
        Enforce-Subnet-Private = {
          enforcement_mode = "Default"
        }
        Deploy-Private-DNS-Zones = {
          enforcement_mode = "Default"
          parameters = {
            dnsZoneSubscriptionId    = jsonencode({ value = local.core_subscription_id })
            dnsZoneResourceGroupName = jsonencode({ value = local.private_link_private_dns_zones_rg_name })
            dnsZoneRegion            = jsonencode({ value = local.secondary_region })
          }
        }
      }
    }
  }
}
