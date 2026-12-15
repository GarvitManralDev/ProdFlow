resource "aws_iam_openid_connect_provider" "github" {
    url = "https://token.actions.githubusercontent.com"
    client_id_list = ["sts.amazonaws.com"]
}

# Who may assume the role: only workflows on main of this repo.
resource "aws_iam_role" "github_actions" {
    name = "${var.project}-github-actions"
    max_session_duration = 3600
    assume_role_policy = templatefile("${path.module}/policies/github-actions-trust.json", {
        oidc_provider_arn = aws_iam_openid_connect_provider.github.arn
        github_repository = "${var.github_owner}/${var.github_repo}"
    })
}

# What the role may do: push images to this project's ECR repos only.
resource "aws_iam_policy" "ecr_push" {
    name = "${var.project}-ecr-push"
    description = "Push images to the ${var.project}/* ECR repositories"
    policy = templatefile("${path.module}/policies/ecr-push.json", {
        region     = var.aws_region
        account_id = var.account_id
        project    = var.project
    })
}

resource "aws_iam_role_policy_attachment" "github_actions_ecr_push" {
    role = aws_iam_role.github_actions.name
    policy_arn = aws_iam_policy.ecr_push.arn
}
