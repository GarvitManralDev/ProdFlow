variable "project" {
    type = string
    description = "Project name: prefixes ECR repos and IAM roles, and is used as a tag"
}

variable "account_id" {
    type = string
    description = "12-digit AWS account ID; the provider refuses to run in any other account"
    validation {
        condition = can(regex("^[0-9]{12}$", var.account_id))
        error_message = "account_id must be exactly 12 digits."
    }
}

variable "aws_region" {
    type = string
    description = "AWS region for every resource in this stack"
}

variable "github_owner" {
    type = string
    description = "GitHub user or organisation that owns the repository"
}

variable "github_repo" {
    type = string
    description = "GitHub repository name allowed to assume the CI role (case-sensitive)"
}

variable "ecr_repositories" {
    type = list(string)
    description = "One ECR repository is created per service: <project>/<service>"
}
