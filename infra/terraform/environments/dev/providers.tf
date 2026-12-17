provider "aws" {
    region = var.aws_region
    allowed_account_ids = [var.account_id]
    default_tags {
        tags = {
            project = var.project
            environment = var.environment
            owner = var.github_owner
            managed_by = "terraform"
        }
    }
}

# Helm installs charts into the EKS cluster created by this same configuration.
provider "helm" {
    kubernetes = {
        host = module.prodflow.cluster_endpoint
        cluster_ca_certificate = base64decode(module.prodflow.cluster_certificate_authority)
        exec = {
            api_version = "client.authentication.k8s.io/v1beta1"
            command = "aws"
            args = ["eks", "get-token", "--cluster-name", module.prodflow.cluster_name, "--region", var.aws_region]
        }
    }
}
