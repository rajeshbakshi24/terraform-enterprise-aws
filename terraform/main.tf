terraform {
  required_version = ">= 1.5.0"
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}
provider "aws" {
  region = var.region
}
variable "region" {
  type = string
  default = "ap-southeast-1"
}
module "network" {
  source = "./modules/network"
  name = "rbcloudops-lab"
  cidr = "10.42.0.0/16"
  subnets = {
    a = { cidr = "10.42.1.0/24", az = "${var.region}a" }
    b = { cidr = "10.42.2.0/24", az = "${var.region}b" }
  }
}
output "vpc_id" {
  value = module.network.vpc_id
}
