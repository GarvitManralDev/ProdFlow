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


variable "kubernetes_version" {
    type = string
    description = "EKS Kubernetes version"
}

variable "node_capacity_type" {
    type = string
    description = "Node capacity: SPOT or ON_DEMAND"
}

variable "node_instance_types" {
    type = list(string)
    description = "Node EC2 instance types"
}

variable "node_desired_size" {
    type = number
    description = "Number of nodes to run normally"
}

variable "node_min_size" {
    type = number
    description = "Fewest nodes"
}

variable "node_max_size" {
    type = number
    description = "Most nodes"
}


variable "db_instance_class" {
    type = string
    description = "RDS instance size"
}
