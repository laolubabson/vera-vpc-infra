output "vpc_id" {
  value = module.vpc.vpc_id
}

output "public_subnets" {
  value = module.vpc.public_subnets
}

output "private_subnets" {
  value = module.vpc.private_subnets
}

output "database_subnets" {
  value = module.vpc.database_subnets
}

output "private_subnet_cidr" {
  value = module.vpc.private_subnets_cidr_blocks
}

output "database_subnet_cidr" {
  value = module.vpc.database_subnets_cidr_blocks
}

output "public_subnet_cidr" {
  value = module.vpc.public_subnets_cidr_blocks
}

output "private_route_table_ids" {
  value = module.vpc.private_route_table_ids
}

output "public_route_table_ids" {
  value = module.vpc.public_route_table_ids
}