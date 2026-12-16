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

    kubernetes_version = var.kubernetes_version
    node_capacity_type = var.node_capacity_type
    node_instance_types = var.node_instance_types
    node_desired_size = var.node_desired_size
    node_min_size = var.node_min_size
    node_max_size = var.node_max_size

    db_instance_class = var.db_instance_class
}
