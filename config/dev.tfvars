# terraform.tfvars
cust_name          = "vera"
vpc_cidr           = "10.80.0.0/16"
azs                = ["eu-west-1a", "eu-west-1b"]
private_subnets    = ["10.80.10.0/24", "10.80.11.0/24"]
public_subnets     = ["10.80.0.0/24", "10.80.1.0/24"]
database_subnets   = ["10.80.12.0/24", "10.80.13.0/24"]
enable_nat_gateway = true
create_igw         = true
#project            = "vera"
#owner              = "vera"
region             = "eu-west-1"
account_id         = "123456789123"
deploy_role        = "vera-deployment-role"
env                = "dev"


