module "vpc" {
  source = "terraform-aws-modules/vpc/aws"

  name            = var.vpc_name
  cidr            = var.vpc_cidr
  azs             = var.azs
  private_subnets = var.private_subnets
  public_subnets  = var.public_subnets
  database_subnets = var.database_subnets

  enable_nat_gateway            = var.enable_nat_gateway
  enable_vpn_gateway            = false
  create_igw                    = true
  manage_default_network_acl    = false
  manage_default_route_table    = false
  manage_default_security_group = false
  single_nat_gateway            = var.single_nat_gateway

  enable_flow_log           = var.enable_flow_log
  flow_log_destination_type = var.flow_log_destination_type
  flow_log_destination_arn  = var.flow_log_destination_arn

  vpc_flow_log_tags = var.vpc_flow_log_tags
  tags              = var.tags
}
