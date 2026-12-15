module "vpc" {
   # source = "git::https://github.com/SritejaNemani/terraform-aws-vpc.git?ref=main"
   source = "../../terraform-aws-vpc"
   project = var.project
   environment = var.environment
   is_peering_required = true
}