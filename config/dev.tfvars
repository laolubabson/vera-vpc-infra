# terraform.tfvars
cust_name          = "tela"
vpc_cidr           = "10.94.0.0/16"
azs                = ["eu-west-1a", "eu-west-1b"]
private_subnets    = ["10.94.10.0/24", "10.94.11.0/24"]
public_subnets     = ["10.94.0.0/24", "10.94.1.0/24"]
database_subnets   = ["10.94.12.0/24", "10.94.13.0/24"]
enable_nat_gateway = true
create_igw         = true
#project            = "tela"
#owner              = "tela"
region             = "eu-west-1"
account_id         = "433557405867"
deploy_role        = "tela-deployment-role"
env                = "dev"


