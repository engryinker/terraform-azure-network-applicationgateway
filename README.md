# terraform-azure-network-applicationgateway

Org-standard Terraform wrapper for: **application gateways**.

Deploys into an existing resource group (passed in via `resource_group_name` / `location`) -- this module does not create the resource group itself. Compose with [terraform-azure-naming](https://github.com/engryinker/terraform-azure-naming) for names and [terraform-azure-tags](https://github.com/engryinker/terraform-azure-tags) for the `tags` input.

## Usage

```hcl
module "network-applicationgateway" {
  source = "git::https://github.com/engryinker/terraform-azure-network-applicationgateway.git?ref=v1.0.0"

  resource_group_name = azurerm_resource_group.this.name
  location            = azurerm_resource_group.this.location
  tags                = module.tags.tags

  application_gateways = {
    example = {
      # see Inputs below -- every field upstream supports, see linked AVM module docs for the full schema
    }
  }
}
```

See [`examples/basic`](examples/basic) for a minimal runnable (zero-instance) example.

## Inputs

Beyond the standard `resource_group_name`, `location`, `tags`, `enable_telemetry` module-level variables, each map variable below mirrors its upstream AVM module's inputs 1:1 (fields typed `any` carry complex nested upstream schemas -- see the linked module docs):

### `application_gateways` (application gateways)

Wraps [Azure/avm-res-network-applicationgateway/azurerm](https://registry.terraform.io/modules/Azure/avm-res-network-applicationgateway/azurerm/0.5.3) v0.5.3.

| Field | Type | Required | Notes |
| --- | --- | --- | --- |
| `name` | `string` | yes | Resource name. |
| `entra_jwt_validation_configs` | `any` | no |  |
| `lock` | `any` | no |  |
| `managed_identities` | `any` | no |  |
| `authentication_certificates` | `any` | no |  |
| `backend_address_pools` | `any` | no |  |
| `enable_fips` | `bool` | no |  |
| `probes` | `any` | no |  |
| `rewrite_rule_sets` | `any` | no |  |
| `trusted_root_certificates` | `any` | no |  |
| `firewall_policy` | `any` | no |  |
| `gateway_ip_configurations` | `any` | no |  |
| `diagnostic_settings` | `any` | no |  |
| `enable_http2` | `bool` | no |  |
| `frontend_ip_configurations` | `any` | no |  |
| `global_configuration` | `any` | no |  |
| `redirect_configurations` | `any` | no |  |
| `web_application_firewall_configuration` | `any` | no |  |
| `private_endpoints` | `any` | no |  |
| `custom_error_configurations` | `any` | no |  |
| `frontend_ports` | `any` | no |  |
| `listeners` | `any` | no |  |
| `load_distribution_policies` | `any` | no |  |
| `private_link_configurations` | `any` | no |  |
| `sku` | `any` | no |  |
| `autoscale_configuration` | `any` | no |  |
| `http_listeners` | `any` | no |  |
| `ssl_certificates` | `any` | no |  |
| `ssl_policy` | `any` | no |  |
| `url_path_maps` | `any` | no |  |
| `role_assignments` | `any` | no |  |
| `force_firewall_policy_association` | `bool` | no |  |
| `routing_rules` | `any` | no |  |
| `ssl_profiles` | `any` | no |  |
| `customer_managed_key` | `any` | no |  |
| `backend_http_settings_collection` | `any` | no |  |
| `backend_settings_collection` | `any` | no |  |
| `request_routing_rules` | `any` | no |  |
| `trusted_client_certificates` | `any` | no |  |
| `zones` | `list(string)` | no |  |
| `tags` | `map(string)` | no | Overrides the module-level `tags` for this entry only. |
| `enable_telemetry` | `bool` | no | Overrides the module-level `enable_telemetry` for this entry only. |

## Outputs

- `application_gateways` -- map (same keys as the input) of every output from each created application gateways.
