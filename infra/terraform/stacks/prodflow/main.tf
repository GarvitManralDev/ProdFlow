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

module "eks" {
    source = "../../modules/eks"
    name = "${var.project}-${var.environment}"
    kubernetes_version = var.kubernetes_version
    subnet_ids = module.vpc.private_subnet_ids
    capacity_type = var.node_capacity_type
    instance_types = var.node_instance_types
    desired_size = var.node_desired_size
    min_size = var.node_min_size
    max_size = var.node_max_size
}

module "rds" {
    source = "../../modules/rds"
    name = "${var.project}-${var.environment}"
    vpc_id = module.vpc.vpc_id
    subnet_ids = module.vpc.private_subnet_ids
    allowed_security_group_ids = [module.eks.cluster_security_group_id]
    db_secret_name = module.secrets.secret_name          # this environment's own secret
    instance_class = var.db_instance_class
}

module "eks_addons_iam" {
    source = "../../modules/eks-addons-iam"
    name = "${var.project}-${var.environment}"
    cluster_name = module.eks.cluster_name
}

module "alb_controller" {
    source = "../../modules/alb-controller"
    cluster_name = module.eks.cluster_name
    vpc_id = module.vpc.vpc_id
    aws_region = var.aws_region
    chart_version = "3.8.0"            # controller v3.8.0, same as policies/aws-load-balancer-controller.json
    depends_on = [module.eks, module.eks_addons_iam]   # needs running nodes and its IAM role first
}
