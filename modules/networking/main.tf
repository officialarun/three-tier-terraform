/* Networking module - minimal cross-cloud inputs. Implementations for providers live in root modules that call provider-specific resources. */
// This file intentionally minimal: modules should create VPC/VNet via provider-specific submodules.

output "public_subnets" {
  value = var.public_subnets
}

output "private_subnets" {
  value = var.private_subnets
}
