# ---------- AWS Load Balancer Controller (step 6.1) ----------

# Who may use the role: pods, through EKS Pod Identity.
resource "aws_iam_role" "alb_controller" {
    name = "${var.name}-alb-controller"
    assume_role_policy = file("${path.module}/policies/pod-identity-trust.json")
}

# What the role may do: AWS's official policy for the controller (v3.8.0).
resource "aws_iam_policy" "alb_controller" {
    name = "${var.name}-alb-controller"
    description = "Lets the AWS Load Balancer Controller create and manage ALBs"
    policy = file("${path.module}/policies/aws-load-balancer-controller.json")
}

resource "aws_iam_role_policy_attachment" "alb_controller" {
    role = aws_iam_role.alb_controller.name
    policy_arn = aws_iam_policy.alb_controller.arn
}

# The link: the pod using this ServiceAccount gets the role.
resource "aws_eks_pod_identity_association" "alb_controller" {
    cluster_name = var.cluster_name
    namespace = "kube-system"
    service_account = "aws-load-balancer-controller"
    role_arn = aws_iam_role.alb_controller.arn
}
