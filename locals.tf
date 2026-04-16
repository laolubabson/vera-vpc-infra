locals {
  tags = {
    Environment = var.env
  }
  vpc_name = "${var.cust_name}-vpc-${var.env}"
}


