terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  required_version = ">= 1.10"

  backend "s3" {
    key = "mini-project/app/terraform.tfstate"

  }
}

data "aws_vpc" "default" {
  default = true

}
provider "aws" {
  region = "us-east-1"
  default_tags {
    tags = {
      Project   = "mini-project"
      ManagedBy = "terraform"
    }

  }
}

# Call the re-usable sg-module (modules/sg)

module "sg" {

  source = "../modules/sg"

  vpc_id           = data.aws_vpc.default.id
  ssh_allowed_cidr = var.ssh_allowed_cidr
}



module "ec2" {

  source = "../modules/ec2"

  vpc_security_group_ids = [module.sg.security_group_id]

  ssh_public_key_path = var.public_key_path
}




















