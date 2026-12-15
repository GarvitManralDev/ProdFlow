resource "aws_ecr_repository" "repository" {
    name = var.repository_name
    image_tag_mutability = "IMMUTABLE"
    image_scanning_configuration {
        scan_on_push = true
    }
}

resource "aws_ecr_lifecycle_policy" "retention" {
    repository = aws_ecr_repository.repository.name
    policy = file("${path.module}/policies/ecr-lifecycle.json")
}
