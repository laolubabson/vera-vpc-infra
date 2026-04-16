output "private_subnets" {
  value = module.vpc.private_subnets
}

output "public_subnets" {
  value = module.vpc.public_subnets
}

output "vpc_id" {
  value = module.vpc.vpc_id
}

output "private_subnet_cidr" {
  value = module.vpc.private_subnet_cidr
}

output "public_subnet_cidr" {
  value = module.vpc.public_subnet_cidr
}

output "database_subnets" {
  value = module.vpc.database_subnets
}


