/* Example Azure RM backend - edit with real storage_account_name, container_name and key before init */
terraform {
  backend "azurerm" {
    resource_group_name  = "your-tfstate-rg"
    storage_account_name = "yourtfstatestorage"
    container_name       = "tfstate"
    key                  = "dev.terraform.tfstate"
  }
}
