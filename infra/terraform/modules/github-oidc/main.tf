resource "aws_iam_openid_connect_provider" "github" {
    url = "https://token.actions.githubusercontent.com"
    client_id_list = ["sts.amazonaws.com"]
}

# Who may assume the role: only workflows on main of this repo.
resource "aws_iam_role" "github_actions" {
    name = "${var.name}-github-actions"
    max_session_duration = 3600
    assume_role_policy = templatefile("${path.module}/policies/github-actions-trust.json", {
        oidc_provider_arn = aws_iam_openid_connect_provider.github.arn
        github_repository = "${var.github_owner}/${var.github_repo}"
    })
}

# What the role may do: decided by the caller.
resource "aws_iam_policy" "permissions" {
    name = "${var.name}-github-actions"
    description = "Permissions of the ${var.name}-github-actions role"
    policy = var.permissions_policy
}

resource "aws_iam_role_policy_attachment" "github_actions_permissions" {
    role = aws_iam_role.github_actions.name
    policy_arn = aws_iam_policy.permissions.arn
}
