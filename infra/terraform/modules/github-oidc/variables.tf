variable "project" {
    type = string
    description = "Prefix for the role and policy names, and the ECR repositories the role may push to"
}

variable "account_id" {
    type = string
    description = "AWS account that owns the ECR repositories"
}

variable "aws_region" {
    type = string
    description = "Region of the ECR repositories"
}

variable "github_owner" {
    type = string
    description = "GitHub user or organisation that owns the repository"
}

variable "github_repo" {
    type = string
    description = "GitHub repository allowed to assume the role (case-sensitive)"
}
