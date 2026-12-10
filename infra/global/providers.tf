terraform {
  required_version = ">= 1.17.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  backend "s3" {
    # bucket       = "tf-core-gallery-tfstate-{UNIQUE-S3BUCKET-PREFIX}"
    bucket       = "tf-core-gallery-tfstate-kdt4"                       #eks와 같이 쓰기 때문에 ec2라는 말을 붙이지 않는다.
    key          = "global/terraform.tfstate"
    region       = "ap-northeast-2"
    encrypt      = true
    use_lockfile = true
  }
}

provider "aws" {
  region = "ap-northeast-2"

  default_tags {
    tags = {
      Organization = local.org
      Project      = local.project
      ManagedBy    = "Terraform"
    }
  }
}
