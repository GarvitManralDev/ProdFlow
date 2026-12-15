output "role_arn" {
    description = "Set as role-to-assume in aws-actions/configure-aws-credentials"
    value = aws_iam_role.github_actions.arn
}

output "oidc_provider_arn" {
    description = "GitHub OIDC provider; one per AWS account, reusable by other roles"
    value = aws_iam_openid_connect_provider.github.arn
}
