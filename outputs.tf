output "application_gateways" {
  description = "Map (same keys as var.application_gateways) of every output from each application gateways created -- see upstream module docs for the full shape."
  value       = module.application_gateway
}
