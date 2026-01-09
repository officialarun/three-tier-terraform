/* Compute module - provider specific resources should be implemented in caller code.
   This placeholder outputs a computed list of instance identifiers (logical) and a sample map that callers should replace with actual instance IDs/IPs after creating provider resources. */

locals {
  instances = [for idx in range(var.count) : "${var.name}-${idx}"]
}

output "instance_names" {
  value = local.instances
}
