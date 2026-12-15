variable "name" {
    type = string
    description = "Prefix for the role and policy names: <name>-github-actions"
}

variable "github_owner" {
    type = string
    description = "GitHub user or organisation that owns the repository"
}

variable "github_repo" {
    type = string
    description = "GitHub repository allowed to assume the role (case-sensitive)"
}

variable "permissions_policy" {
    type = string
    description = "IAM policy JSON: what the CI role may do"
}
