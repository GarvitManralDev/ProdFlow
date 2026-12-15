# The prodflow stack: the standard set of building blocks every environment gets.
# ProdFlow's own decisions (its policies) live in ./policies; modules only know how to create things.

module "ecr_api" {
    source = "../../modules/ecr"
    repository_name = "${var.project}/api"
    lifecycle_policy = file("${path.module}/policies/ecr-lifecycle.json")
}

module "ecr_web" {
    source = "../../modules/ecr"
    repository_name = "${var.project}/web"
    lifecycle_policy = file("${path.module}/policies/ecr-lifecycle.json")
}

module "github_oidc" {
    source = "../../modules/github-oidc"
    name = var.project
    github_owner = var.github_owner
    github_repo = var.github_repo
    permissions_policy = templatefile("${path.module}/policies/ecr-push.json", {
        region = var.aws_region
        account_id = var.account_id
        project = var.project
    })
}

module "secrets" {
    source = "../../modules/secrets"
    project = var.project
    environment = var.environment
}

module "vpc" {
    source = "../../modules/vpc"
    name = "${var.project}-${var.environment}"
    cidr = var.vpc_cidr
    azs = var.azs
}
