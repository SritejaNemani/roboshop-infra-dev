resource "aws_instance" "bastion" {
  ami           = local.ami_id
  instance_type = "t3.micro"
  iam_instance_profile = aws_iam_instance_profile.bastion.name   # Attach the below created Instance Profile to our EC2 instance
  subnet_id = local.public_subnet_id
  vpc_security_group_ids = [local.bastion_sg_id]

   tags = merge(
    {
    Name = "${var.project}-${var.environment}-bastion"
    },
    local.common_tags
   )
}

# 1. Create the IAM Role with an EC2 trust policy
resource "aws_iam_role" "bastion" {
  name = "RoboshopDevBastion"

  # Terraform's "jsonencode" function converts a
  # Terraform expression result to valid JSON syntax.
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Sid    = ""
        Principal = {
          Service = "ec2.amazonaws.com"
        }
      },
    ]
  })

  tags = merge(
    {
    Name = "RoboshopDevBastion"
    },
    local.common_tags
   )
}

# 2. Attach a permissions policy to the role (e.g., EC2 FullAccess)
resource "aws_iam_role_policy_attachment" "bastion" {
  role       = aws_iam_role.bastion.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonEC2FullAccess"  #get arn from policy page in AWS
}

# 3. Create the IAM Instance Profile (the container for EC2)
resource "aws_iam_instance_profile" "bastion" {
  name = "${var.project}-${var.environment}-bastion"
  role = aws_iam_role.bastion.name
}


