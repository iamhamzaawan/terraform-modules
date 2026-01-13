# ECR Repository
resource "aws_ecr_repository" "this" {
  count = var.create ? 1 : 0

  name                 = var.repository_name
  image_tag_mutability = var.image_tag_mutability

  image_scanning_configuration {
    scan_on_push = var.scan_on_push
  }

  encryption_configuration {
    encryption_type = var.encryption_type
    kms_key         = var.kms_key
  }

  tags = merge(
    var.tags,
    {
      Name = var.repository_name
    }
  )
}

resource "aws_ecr_lifecycle_policy" "this" {
  count      = var.create && var.create_lifecycle_policy ? 1 : 0
  repository = aws_ecr_repository.this[0].name

  policy = var.lifecycle_policy
}

resource "aws_ecr_repository_policy" "this" {
  count      = var.create && length(local.all_policy_statements) > 0 ? 1 : 0
  repository = aws_ecr_repository.this[0].name

  policy = jsonencode({
    Version   = "2012-10-17"
    Statement = local.all_policy_statements
  })
}
