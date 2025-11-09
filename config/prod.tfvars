cust_name          = "tela"
vpc_cidr           = "10.92.0.0/16"
azs                = ["eu-west-1a", "eu-west-1b"]
private_subnets    = ["10.92.128.0/24", "10.92.129.0/24"]
public_subnets     = ["10.92.0.0/24", "10.92.1.0/24"]
database_subnets   = ["10.92.130.0/24", "10.92.131.0/24"]
enable_nat_gateway = true
create_igw         = true
#project            = "tela"
#owner              = "tela"
region             = "eu-west-1"
account_id         = "279994759787"
deploy_role        = "tela-deployment-role"
env                = "prod"


