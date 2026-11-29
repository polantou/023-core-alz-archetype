# Intermediate root (`mg-core`): 018 to 023

The comparison uses `intermediate_root_custom` from each baseline, with the
custom library taking precedence over the Microsoft library as in `terraform.tf`.
Existing overrides and enforcement modes are unchanged except as listed below.

## Added parameters

| Assignment | Parameter | 023 default |
| --- | --- | --- |
| `Enforce-GR-Compute0` | `autoHotPatch` | `"Deny"` (moved from Automation; the 018 override was also `"Deny"`) |
| `Deploy-Diag-LogsCat` | `effect` | `"DeployIfNotExists"` |
| `Deploy-Diag-LogsCat` | `diagnosticSettingName` | `"setByPolicy-LogAnalytics"` |
| `Deploy-Diag-LogsCat` | `resourceLocationList` | `["*"]` |
| `Deploy-Diag-LogsCat` | `resourceTypeList` | Full built-in array, reproduced below |
| `Deploy-Diag-LogsCat` | `logAnalytics` | No initiative default. The 023 assignment supplies `/subscriptions/00000000-0000-0000-0000-000000000000/resourcegroups/placeholder/providers/Microsoft.OperationalInsights/workspaces/placeholder-la`. |

`Deploy-Diag-LogsCat` is new to this management group. **Before applying**, set
`diagnostics_log_analytics_workspace_id` to the full resource ID of the destination
workspace. The Terraform input is required so the library placeholder is not deployed.
The other four values come from the [Microsoft built-in initiative, version 1.1.0](https://github.com/Azure/azure-policy/blob/ef6a0f9af504ba0a6171aa4199a0d60065595675/built-in-policies/policySetDefinitions/Monitoring/AzureMonitor_DiagSettings_logAnalytics_allLogs.json).
The assignment selects `1.*.*`; the explicit resource-type list pins the reviewed
default rather than automatically adding new resource types in a future version.

## Removed parameters

| Assignment | Parameter | Previous override | Reason |
| --- | --- | --- | --- |
| `Enforce-GR-Automation0` | `autoHotPatch` | `"Deny"` | Not accepted by `Enforce-Guardrails-Automation_20260910`; now configured under Compute. |
| `Enforce-GR-Network0` | `appGwWaf` | `"Deny"` | Not accepted by `Enforce-Guardrails-Network_20260714`; other WAF overrides remain unchanged. |

## `Deploy-Diag-LogsCat.resourceTypeList` default

```json
[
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
  "microsoft.workloads/sapvirtualinstances"
]
```
