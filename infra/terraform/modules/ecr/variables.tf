variable "repository_name" {
    type = string
    description = "Full repository name, e.g. prodflow/api"
}

variable "lifecycle_policy" {
    type = string
    description = "Lifecycle policy JSON: which images to expire"
}
