variable "name" {
  type = string
}

variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "public_subnet_id" {
  type = string
}

variable "private_subnet_ids" {
  type = list(string)
}

variable "backend_private_ips" {
  type = list(string)
  default = []
}

variable "pfx_base64" {
  type = string
  default = ""
}

variable "pfx_password" {
  type = string
  default = ""
  sensitive = true
}

variable "tags" {
  type = map(string)
  default = {}
}
