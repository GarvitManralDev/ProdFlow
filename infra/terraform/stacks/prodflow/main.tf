# The prodflow stack: the standard set of building blocks every environment gets.

module "ecr_api" {
    source = "../../modules/ecr"
    repository_name = "${var.project}/api"
}

module "ecr_web" {
    source = "../../modules/ecr"
    repository_name = "${var.project}/web"
}

module "github_oidc" {
    source = "../../modules/github-oidc"
    project = var.project
    account_id = var.account_id
    aws_region = var.aws_region
    github_owner = var.github_owner
    github_repo = var.github_repo
}

module "secrets" {
    source = "../../modules/secrets"
    project = var.project
    environment = var.environment
}
