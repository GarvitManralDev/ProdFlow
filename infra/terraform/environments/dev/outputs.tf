output "github_actions_role_arn" {
    description = "Set as role-to-assume in aws-actions/configure-aws-credentials"
    value = module.prodflow.github_actions_role_arn
}

output "ecr_repository_urls" {
    description = "Image name prefix per service"
    value = module.prodflow.ecr_repository_urls
}

output "db_secret_name" {
    description = "Secrets Manager name of this environment's DB secret"
    value = module.prodflow.db_secret_name
}

output "vpc_id" {
    description = "VPC ID"
    value = module.prodflow.vpc_id
}

output "cluster_name" {
    description = "EKS cluster name"
    value = module.prodflow.cluster_name
}

output "kubeconfig_command" {
    description = "Run this to point kubectl at the cluster"
    value = module.prodflow.kubeconfig_command
}

output "rds_endpoint" {
    description = "Database hostname"
    value = module.prodflow.rds_endpoint
}
