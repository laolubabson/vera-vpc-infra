cust_name          = "vera"
vpc_cidr           = "10.82.0.0/16"
azs                = ["eu-west-1a", "eu-west-1b"]
private_subnets    = ["10.82.128.0/24", "10.82.129.0/24"]
public_subnets     = ["10.82.0.0/24", "10.82.1.0/24"]
database_subnets   = ["10.82.130.0/24", "10.82.131.0/24"]
enable_nat_gateway = true
create_igw         = true
#project            = "vera"
#owner              = "vera"
region             = "eu-west-1"
account_id         = "123456789012"
deploy_role        = "vera-deployment-role"
env                = "prod"



