terraform{

    required_version = ">= 1.11"

    required_providers {
        aws = {source = "hashicorp/aws", version = "~> 6.0"}
        random = {source = "hashicorp/random", version = "~>3.6"}
    }

    backend "s3" {
        bucket = "prodflow-tfstate"
        key = "foundation/terraform.tfstate"
        region = "ap-south-1"
        encrypt = true 
        use_lockfile = true 
    }
}

provider "aws" {
    region = var.aws_region
    allowed_account_ids = [var.account_id]
    default_tags {
        tags = {
            project = var.project
            owner = var.github_owner 
            managed_by = "terraform"
        }
    }
}
