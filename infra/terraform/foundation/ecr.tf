resource "aws_ecr_repository" "services" {
    for_each = toset(["api", "web"])
    name = "prodflow/${each.key}"
    image_tag_mutability = "IMMUTABLE"
    image_scanning_configuration {
        scan_on_push = true
    }
}

resource "aws_ecr_lifecycle_policy" "retention" {
    for_each = aws_ecr_repository.services
    repository = each.value.name
    policy = file("${path.module}/policies/ecr-lifecycle.json")
}
