environment = "dev"
enable_aws = true
enable_azure = true

aws_region = "us-east-1"

# Azure required placeholders - replace with real values before running terraform in CI or locally
admin_ssh_key = "ssh-rsa AAAAB3Nza... your-public-key"
container_image = ""
acr_login_server = ""
acr_username = ""
acr_password = ""

# Optional App Gateway PFX (base64) and password - leave blank for no PFX
appgw_pfx_base64 = ""
appgw_pfx_password = ""
