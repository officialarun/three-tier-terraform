/* nginx-app module: builds or references a container image. In real usage, build pushed image in CI and provide image reference here. */

output "image" {
  value = "${var.name}:${var.image_tag}"
}
