data "azurerm_resource_group" "this" {
  name = var.resource_group_name
}

module "application_gateway" {
  source   = "Azure/avm-res-network-applicationgateway/azurerm"
  version  = "0.5.3"
  for_each = var.application_gateways

  name                                   = local.application_gateways_names[each.key]
  location                               = var.location
  parent_id                              = data.azurerm_resource_group.this.id
  tags                                   = local.application_gateways_tags[each.key]
  enable_telemetry                       = coalesce(each.value.enable_telemetry, var.enable_telemetry)
  entra_jwt_validation_configs           = each.value.entra_jwt_validation_configs
  lock                                   = each.value.lock
  managed_identities                     = each.value.managed_identities
  authentication_certificates            = each.value.authentication_certificates
  backend_address_pools                  = each.value.backend_address_pools
  enable_fips                            = each.value.enable_fips
  probes                                 = each.value.probes
  rewrite_rule_sets                      = each.value.rewrite_rule_sets
  trusted_root_certificates              = each.value.trusted_root_certificates
  firewall_policy                        = each.value.firewall_policy
  gateway_ip_configurations              = each.value.gateway_ip_configurations
  diagnostic_settings                    = each.value.diagnostic_settings
  enable_http2                           = each.value.enable_http2
  frontend_ip_configurations             = each.value.frontend_ip_configurations
  global_configuration                   = each.value.global_configuration
  redirect_configurations                = each.value.redirect_configurations
  web_application_firewall_configuration = each.value.web_application_firewall_configuration
  private_endpoints                      = each.value.private_endpoints
  custom_error_configurations            = each.value.custom_error_configurations
  frontend_ports                         = each.value.frontend_ports
  listeners                              = each.value.listeners
  load_distribution_policies             = each.value.load_distribution_policies
  private_link_configurations            = each.value.private_link_configurations
  sku                                    = each.value.sku
  autoscale_configuration                = each.value.autoscale_configuration
  http_listeners                         = each.value.http_listeners
  ssl_certificates                       = each.value.ssl_certificates
  ssl_policy                             = each.value.ssl_policy
  url_path_maps                          = each.value.url_path_maps
  role_assignments                       = each.value.role_assignments
  force_firewall_policy_association      = each.value.force_firewall_policy_association
  routing_rules                          = each.value.routing_rules
  ssl_profiles                           = each.value.ssl_profiles
  customer_managed_key                   = each.value.customer_managed_key
  backend_http_settings_collection       = each.value.backend_http_settings_collection
  backend_settings_collection            = each.value.backend_settings_collection
  request_routing_rules                  = each.value.request_routing_rules
  trusted_client_certificates            = each.value.trusted_client_certificates
  zones                                  = each.value.zones
}
