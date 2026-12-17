# ---------- control plane ----------

# The role EKS itself uses to manage AWS resources for the cluster.
resource "aws_iam_role" "cluster" {
    name = "${var.name}-eks-cluster"
    assume_role_policy = file("${path.module}/policies/eks-cluster-trust.json")
}

resource "aws_iam_role_policy_attachment" "cluster" {
    role = aws_iam_role.cluster.name
    policy_arn = "arn:aws:iam::aws:policy/AmazonEKSClusterPolicy"
}

resource "aws_eks_cluster" "cluster" {
    name = var.name
    version = var.kubernetes_version
    role_arn = aws_iam_role.cluster.arn

    access_config {
        authentication_mode = "API"                         # who may use the cluster = EKS access entries
        bootstrap_cluster_creator_admin_permissions = true  # your IAM identity becomes cluster-admin
    }

    vpc_config {
        subnet_ids = var.subnet_ids
        endpoint_private_access = true      # nodes reach the API inside the VPC
        endpoint_public_access = true       # kubectl from your laptop
    }

    depends_on = [aws_iam_role_policy_attachment.cluster]  # make the role has the required permission first and then the clustor formation
                                                           # takes place
}

# ---------- nodes ----------

# The role the EC2 nodes use: join the cluster, set up pod networking, pull images from ECR.
resource "aws_iam_role" "node" {
    name = "${var.name}-eks-node"
    assume_role_policy = file("${path.module}/policies/eks-node-trust.json")
}

resource "aws_iam_role_policy_attachment" "node" {
    for_each = toset([
        "arn:aws:iam::aws:policy/AmazonEKSWorkerNodePolicy",
        "arn:aws:iam::aws:policy/AmazonEKS_CNI_Policy",
        "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryReadOnly",
    ])
    role = aws_iam_role.node.name
    policy_arn = each.value
}

resource "aws_eks_node_group" "nodes" {
    cluster_name = aws_eks_cluster.cluster.name
    node_group_name = "default"
    node_role_arn = aws_iam_role.node.arn
    subnet_ids = var.subnet_ids
    capacity_type = var.capacity_type
    instance_types = var.instance_types

    scaling_config {
        desired_size = var.desired_size
        min_size = var.min_size
        max_size = var.max_size
    }

    update_config {
        max_unavailable = 1                 # replace nodes one at a time
    }

    depends_on = [aws_iam_role_policy_attachment.node]
}

# ---------- add-ons ----------

resource "aws_eks_addon" "addons" {
    for_each = toset(["vpc-cni", "coredns", "kube-proxy", "eks-pod-identity-agent", "metrics-server"])   # metrics-server: CPU numbers for the autoscaler (6.6)
    cluster_name = aws_eks_cluster.cluster.name
    addon_name = each.key
    # NetworkPolicy enforcement in the VPC CNI (used in step 12)
    configuration_values = each.key == "vpc-cni" ? jsonencode({enableNetworkPolicy = "true"}) : null
    depends_on = [aws_eks_node_group.nodes]   # CoreDNS needs nodes to run on
}
