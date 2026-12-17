# The AWS Load Balancer Controller: turns Ingresses into ALBs.
resource "helm_release" "alb_controller" {
    name = "aws-load-balancer-controller"
    repository = "https://aws.github.io/eks-charts"
    chart = "aws-load-balancer-controller"
    version = var.chart_version
    namespace = "kube-system"

    set = [
        {name = "clusterName", value = var.cluster_name},
        {name = "serviceAccount.name", value = "aws-load-balancer-controller"},    # must match the Pod Identity association
        {name = "region", value = var.aws_region},
        {name = "vpcId", value = var.vpc_id},
    ]
}
