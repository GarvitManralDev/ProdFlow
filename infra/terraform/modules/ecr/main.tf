resource "aws_ecr_repository" "repository" {
    name = var.repository_name
    image_tag_mutability = "IMMUTABLE"
    force_delete = true                 # terraform destroy also deletes the images
    image_scanning_configuration {
        scan_on_push = true
    }
}

resource "aws_ecr_lifecycle_policy" "retention" {
    repository = aws_ecr_repository.repository.name
    policy = var.lifecycle_policy
}
