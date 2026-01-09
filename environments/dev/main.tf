variable "environment" {
  type = string
}

variable "enable_aws" {
  type = bool
}

variable "enable_azure" {
  type = bool
}

variable "aws_region" {  
  type    = string
  default = "us-east-1"
}

variable "admin_ssh_key" {
  type = string
  default=""
}

variable "container_image" {
  type = string
  default = ""
}

variable "acr_login_server" {
  type = string
  default = ""
}

variable "acr_username" {
  type = string
  default = ""
}

variable "acr_password" {
  type = string
  default = ""
}

variable "appgw_pfx_base64" {
  type = string
  default = ""
}

variable "appgw_pfx_password" {
  type = string
  default = ""
}

provider "aws" {
  region = var.aws_region
  # credentials from env or shared config
}

provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "rg" {
  count    = var.enable_azure ? 1 : 0
  name     = "rg-${var.environment}"
  location = "eastus"
}

module "networking" {
  source = "../../modules/networking"
  name = "example-${var.environment}"
  cidr = "10.0.0.0/16"
  public_subnets = ["10.0.1.0/24"]
  private_subnets = ["10.0.2.0/24"]
}

module "app" {
  source = "../../modules/nginx-app"
  name = "nginx-${var.environment}"
}

// Azure conditional modules
module "azure_networking" {
  source = "../../modules/azure/networking"
  count  = var.enable_azure ? 1 : 0
  name   = "example-${var.environment}"
  resource_group_name = azurerm_resource_group.rg[0].name
  location = azurerm_resource_group.rg[0].location
  address_space = ["10.1.0.0/16"]
  public_subnet_cidrs = ["10.1.1.0/24"]
  private_subnet_cidrs = ["10.1.2.0/24"]
}

module "azure_compute" {
  source = "../../modules/azure/compute"
  count  = var.enable_azure ? 1 : 0
  name = "nginx-${var.environment}"
  resource_group_name = azurerm_resource_group.rg[0].name
  location = azurerm_resource_group.rg[0].location
  subnet_id = element(module.azure_networking[0].private_subnet_ids, 0)
  admin_ssh_key = var.admin_ssh_key
  admin_username = "azureuser"
  container_image = var.container_image
  acr_login_server = var.acr_login_server
  acr_username = var.acr_username
  acr_password = var.acr_password
}

// Application Gateway (optional) - deploy when Azure enabled
module "azure_appgw" {
  source = "../../modules/azure/loadbalancer"
  count  = var.enable_azure ? 1 : 0
  name   = "appgw-${var.environment}"
  resource_group_name = azurerm_resource_group.rg[0].name
  location = azurerm_resource_group.rg[0].location
  public_subnet_id = element(module.azure_networking[0].public_subnet_ids, 0)
  private_subnet_ids = module.azure_networking[0].private_subnet_ids
  backend_private_ips = module.azure_compute[0].private_ips
  pfx_base64 = var.appgw_pfx_base64
  pfx_password = var.appgw_pfx_password
  tags = {}
}
