variable "resource_group_name" {
  description = "Name of the existing resource group to deploy every resource in this module call into. This module does not create the resource group itself."
  type        = string
}

variable "location" {
  description = "Azure region for every resource created by this module call."
  type        = string
}

variable "tags" {
  description = "Default tags applied to every resource created by this module call (e.g. the output of terraform-azure-tags). Overridden per-resource by that resource's own `tags` attribute, if set."
  type        = map(string)
  default     = {}
}

variable "enable_telemetry" {
  description = "Default AVM telemetry opt-in/out applied to every resource created by this module call. See https://aka.ms/avm/telemetry. Overridden per-resource by that resource's own `enable_telemetry` attribute, if set."
  type        = bool
  default     = true
}

variable "application_gateways" {
  description = "Map of application gateways to create, keyed by an arbitrary caller-chosen map key. Mirrors the inputs of Azure/avm-res-network-applicationgateway/azurerm v0.5.3 (https://registry.terraform.io/modules/Azure/avm-res-network-applicationgateway/azurerm/0.5.3) 1:1 -- see upstream docs for the schema of any field typed `any`. `name`, `tags` and `enable_telemetry` (where present upstream) are handled specially by this wrapper; every other field is passed straight through unmodified."
  type = map(object({
    name                                   = string
    tags                                   = optional(map(string))
    enable_telemetry                       = optional(bool)
    entra_jwt_validation_configs           = optional(any, null)
    lock                                   = optional(any, null)
    managed_identities                     = optional(any, null)
    authentication_certificates            = optional(any, null)
    backend_address_pools                  = optional(any, null)
    enable_fips                            = optional(bool, null)
    probes                                 = optional(any, null)
    rewrite_rule_sets                      = optional(any, null)
    trusted_root_certificates              = optional(any, null)
    firewall_policy                        = optional(any, null)
    gateway_ip_configurations              = optional(any, null)
    diagnostic_settings                    = optional(any, null)
    enable_http2                           = optional(bool, null)
    frontend_ip_configurations             = optional(any, null)
    global_configuration                   = optional(any, null)
    redirect_configurations                = optional(any, null)
    web_application_firewall_configuration = optional(any, null)
    private_endpoints                      = optional(any, null)
    custom_error_configurations            = optional(any, null)
    frontend_ports                         = optional(any, null)
    listeners                              = optional(any, null)
    load_distribution_policies             = optional(any, null)
    private_link_configurations            = optional(any, null)
    sku                                    = optional(any, null)
    autoscale_configuration                = optional(any, null)
    http_listeners                         = optional(any, null)
    ssl_certificates                       = optional(any, null)
    ssl_policy                             = optional(any, null)
    url_path_maps                          = optional(any, null)
    role_assignments                       = optional(any, null)
    force_firewall_policy_association      = optional(bool, null)
    routing_rules                          = optional(any, null)
    ssl_profiles                           = optional(any, null)
    customer_managed_key                   = optional(any, null)
    backend_http_settings_collection       = optional(any, null)
    backend_settings_collection            = optional(any, null)
    request_routing_rules                  = optional(any, null)
    trusted_client_certificates            = optional(any, null)
    zones                                  = optional(list(string), null)
  }))
  default = {}
}
