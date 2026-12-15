output "secret_name" {
    description = "Secrets Manager name; RDS and External Secrets read it"
    value = aws_secretsmanager_secret.db.name
}

output "secret_arn" {
    description = "Secret ARN, for IAM policies"
    value = aws_secretsmanager_secret.db.arn
}
