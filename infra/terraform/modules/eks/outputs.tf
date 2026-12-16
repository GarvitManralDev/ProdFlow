output "cluster_name" {
    description = "EKS cluster name"
    value = aws_eks_cluster.cluster.name
}

output "cluster_endpoint" {
    description = "Kubernetes API endpoint"
    value = aws_eks_cluster.cluster.endpoint
}

output "cluster_security_group_id" {
    description = "Security group of the cluster and its managed nodes: RDS allows this one (5.6)"
    value = aws_eks_cluster.cluster.vpc_config[0].cluster_security_group_id
}
