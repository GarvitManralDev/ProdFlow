variable "project" {
    type = string
    description = "Prefix for the secret name: <project>/<environment>/db"
}

variable "environment" {
    type = string
    description = "Environment this secret belongs to, e.g. dev"
}
