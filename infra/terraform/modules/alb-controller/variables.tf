variable "cluster_name" {
    type = string
    description = "EKS cluster the controller manages load balancers for"
}

variable "vpc_id" {
    type = string
    description = "VPC the load balancers are created in"
}

variable "aws_region" {
    type = string
    description = "AWS region of the cluster"
}

variable "chart_version" {
    type = string
    description = "aws-load-balancer-controller Helm chart version; keep it matching the IAM policy's version"
}
