variable "name" {
	type = string
}

variable "count" {
	type    = number
	default = 1
}

variable "instance_type" {
	type    = string
	default = "t3.micro"
}

variable "ami" {
	type = string
}

variable "subnet_id" {
	type = string
}

variable "key_name" {
	type    = string
	default = ""
}

variable "tags" {
	type    = map(string)
	default = {}
}
