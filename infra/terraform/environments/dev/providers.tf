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
