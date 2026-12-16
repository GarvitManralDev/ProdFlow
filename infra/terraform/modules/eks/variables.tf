variable "name" {
    type = string
    description = "Cluster name, also the prefix for its IAM roles, e.g. prodflow-dev"
}

variable "kubernetes_version" {
    type = string
    description = "A version EKS currently supports: aws eks describe-cluster-versions"
}

variable "subnet_ids" {
    type = list(string)
    description = "Private subnets for the cluster and its nodes"
}

variable "capacity_type" {
    type = string
    description = "Node capacity: SPOT (cheap, can be interrupted) or ON_DEMAND"
}

variable "instance_types" {
    type = list(string)
    description = "Node EC2 instance types, e.g. [\"t3.medium\", \"t3a.medium\"]"
}

variable "desired_size" {
    type = number
    description = "Number of nodes to run normally"
}

variable "min_size" {
    type = number
    description = "Fewest nodes the node group may scale down to"
}

variable "max_size" {
    type = number
    description = "Most nodes the node group may scale up to"
}
