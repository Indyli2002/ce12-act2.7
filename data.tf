data "aws_vpc" "ce_learner" {
  filter {
    name   = "tag:Name"
    values = ["ce-learner-vpc"]
  }
}

data "aws_subnet" "public_subnet" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.ce_learner.id]
  }

  filter {
    name   = "tag:Name"
    values = ["ce-learner-vpc-public-*"]
  }
}

data "aws_ami" "amazon_linux" {

  most_recent = true

  owners = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }

}