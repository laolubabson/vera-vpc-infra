module "vpc_endpoint" {
  source = "terraform-aws-modules/vpc/aws//modules/vpc-endpoints"

  vpc_id = module.vpc.vpc_id

  #   create_security_group = true
  #   security_group_name_prefix = "${var.cust_name}-vpc-endpoint-"
  #   security_group_description = "VPC Endpoint Security Group"
  #   security_group_rules = {
  #     ingress_https = {
  #         description = "HTTPS from VPC"
  #         cidr_blocks = var.vpc_cidr
  #     }
  #   }

  endpoints = {
    dynamodb = {
      service         = "dynamodb"
      service_type    = "Gateway"
      route_table_ids = flatten([module.vpc.public_route_table_ids, module.vpc.private_route_table_ids])
      policy          = data.aws_iam_policy_document.vpc_endpoint_policy.json
      tags            = merge(local.tags, tomap({ "Name" = "${var.cust_name}-vpc-endpoint-dynamodb" }))
    },
    s3 = {
      service         = "s3"
      service_type    = "Gateway"
      route_table_ids = flatten([module.vpc.public_route_table_ids, module.vpc.private_route_table_ids])
      policy          = data.aws_iam_policy_document.vpc_endpoint_policy.json
      tags            = merge(local.tags, tomap({ "Name" = "${var.cust_name}-vpc-endpoint-s3" }))
    }
  }
}


data "aws_iam_policy_document" "vpc_endpoint_policy" {
  statement {
    effect    = "Allow"
    actions   = ["*"]
    resources = ["*"]

    principals {
      type        = "*"
      identifiers = ["*"]
    }

    # condition {
    #   test     = "StringNotEquals"
    #   variable = "aws:SourceVpc"

    #   values = [module.vpc.vpc_id]
    # }
  }
}



