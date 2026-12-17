output "github_actions_role_arn" {
    description = "Set as role-to-assume in aws-actions/configure-aws-credentials"
    value = module.github_oidc.role_arn
}

output "ecr_repository_urls" {
    description = "Image name prefix per service"
    value = {
        api = module.ecr_api.repository_url
        web = module.ecr_web.repository_url
    }
}

output "db_secret_name" {
    description = "Secrets Manager name of this environment's DB secret"
    value = module.secrets.secret_name
}

output "vpc_id" {
    description = "VPC ID"
    value = module.vpc.vpc_id
}

output "cluster_name" {
    description = "EKS cluster name"
    value = module.eks.cluster_name
}

output "kubeconfig_command" {
    description = "Run this to point kubectl at the cluster"
    value = "aws eks update-kubeconfig --region ${var.aws_region} --name ${module.eks.cluster_name}"
}

output "rds_endpoint" {
    description = "Database hostname"
    value = module.rds.endpoint
}

output "cluster_endpoint" {
    description = "Kubernetes API endpoint"
    value = module.eks.cluster_endpoint
}

output "cluster_certificate_authority" {
    description = "Cluster CA certificate (base64)"
    value = module.eks.cluster_certificate_authority
}
