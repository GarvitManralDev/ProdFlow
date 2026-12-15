module "prodflow" {
    source = "../../stacks/prodflow"
    project = var.project
    environment = var.environment
    account_id = var.account_id
    aws_region = var.aws_region
    github_owner = var.github_owner
    github_repo = var.github_repo

    vpc_cidr = var.vpc_cidr
    azs = var.azs
}
