resource "aws_vpc" "devops_vpc" {
  cidr_block = "10.0.0.0/16"

  tags = {
    Name = var.KKE_VPC_NAME
  }
}

resource "aws_subnet" "devops_subnet" {
  vpc_id     = aws_vpc.devops_vpc.id
  cidr_block = "10.0.1.0/24"

  depends_on = [
    aws_vpc.devops_vpc
  ]

  tags = {
    Name = var.KKE_SUBNET_NAME
  }
}
