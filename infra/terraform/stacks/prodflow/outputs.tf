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
