variable "name" {
    type = string
    description = "Prefix for role and policy names, e.g. prodflow-dev"
}

variable "cluster_name" {
    type = string
    description = "EKS cluster the Pod Identity associations belong to"
}
