variable "project" {
    type = string
    description = "Project name: prefixes every resource name"
}

variable "environment" {
    type = string
    description = "Environment name, e.g. dev"
}

variable "account_id" {
    type = string
    description = "AWS account the stack is deployed to"
}

variable "aws_region" {
    type = string
    description = "AWS region the stack is deployed to"
}

variable "github_owner" {
    type = string
    description = "GitHub user or organisation that owns the repository"
}

variable "github_repo" {
    type = string
    description = "GitHub repository allowed to assume the CI role (case-sensitive)"
}


variable "vpc_cidr" {
    type = string
    description = "VPC CIDR block, e.g. 10.20.0.0/16"
}

variable "azs" {
    type = list(string)
    description = "Availability zones for the VPC"
}
