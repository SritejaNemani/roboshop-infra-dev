data "aws_ami" "joindevops" {
  most_recent      = true
  owners           = ["973714476881"]

  filter {
    name   = "name"
    values = ["Redhat-9-DevOps-Practice"]
  }

  filter {
    name   = "root-device-type"
    values = ["ebs"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

data "aws_ssm_parameter" "public_subnet_ids" {                         # public subnet ids in aws are stored as StringList eg: "subnet-047473","subnet-8weqh8"
    name = "/${var.project}/${var.environment}/public_subnet_ids"      #so in terraform we have to convert string to list and get 0th element
}                                                                      #refer locals

data "aws_ssm_parameter" "bastion_sg_id" {
    name = "/${var.project}/${var.environment}/bastion_sg_id"
}