terraform {
    required_version = ">= 1.11"

    required_providers {
        aws = {source = "hashicorp/aws", version = "~> 6.0"}
        helm = {source = "hashicorp/helm", version = "~> 3.0"}
    }

    backend "s3" {
        bucket = "prodflow-tfstate"
        key = "environments/dev/terraform.tfstate"
        region = "ap-south-1"
        encrypt = true
        use_lockfile = true
    }
}
