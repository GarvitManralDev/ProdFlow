output "github_actions_role_arn" {
    description = "Set as role-to-assume in aws-actions/configure-aws-credentials"
    value = aws_iam_role.github_actions.arn
}

output "ecr_repository_urls" {
    description = "Image name prefix per service, e.g. <account>.dkr.ecr.<region>.amazonaws.com/prodflow/api"
    value = {for name, repo in aws_ecr_repository.services : name => repo.repository_url}
}
