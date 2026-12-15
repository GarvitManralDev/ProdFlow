output "repository_url" {
    description = "Image name prefix, e.g. <account>.dkr.ecr.<region>.amazonaws.com/prodflow/api"
    value = aws_ecr_repository.repository.repository_url
}

output "repository_arn" {
    description = "Repository ARN"
    value = aws_ecr_repository.repository.arn
}
