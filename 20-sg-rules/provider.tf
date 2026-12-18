terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.33.0"  #terraform aws provider version
    }
  }

  backend "s3" {
    bucket         = "remote-state-nemani-aws-dev" #give the unique bucket name that you created
    key            = "roboshop-dev-sg-rules"
    region         = "us-east-1"
    encrypt        = true
    use_lockfile = true
  }

}

# Configure the AWS Provider

provider "aws" {
  region = "us-east-1"
}

