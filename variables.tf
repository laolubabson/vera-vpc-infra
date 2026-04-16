variable "vpc_cidr" {}

variable "azs" {}
  
variable "private_subnets" {}

variable "public_subnets" {}

variable "database_subnets" {}

variable "enable_nat_gateway" {}

variable "create_igw" {
  default = true
}

variable "single_nat_gateway" {
  default = true
}

variable "cust_name" {}

variable "env" {}

variable "region" {
  default = "eu-west-1"
}

variable "account_id" {}

variable "deploy_role" {}


