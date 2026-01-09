variable "name" {
	type = string
}

variable "resource_group_name" {
	type = string
}

variable "location" {
	type = string
}

variable "vm_size" {
	type    = string
	default = "Standard_B1s"
}

variable "admin_username" {
	type    = string
	default = "azureuser"
}

variable "admin_ssh_key" {
	type = string
}

variable "subnet_id" {
	type = string
}

variable "count" {
	type    = number
	default = 1
}

variable "tags" {
	type    = map(string)
	default = {}
}

variable "container_image" {
	type    = string
	default = ""
}

variable "acr_login_server" {
	type    = string
	default = ""
}

variable "acr_username" {
	type    = string
	default = ""
}

variable "acr_password" {
	type      = string
	default   = ""
	sensitive = true
}
