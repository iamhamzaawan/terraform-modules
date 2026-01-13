locals {
  ecr_read_actions = [
    "ecr:GetDownloadUrlForLayer",
    "ecr:BatchGetImage",
    "ecr:BatchCheckLayerAvailability",
    "ecr:DescribeImages",
    "ecr:DescribeRepositories",
    "ecr:ListImages"
  ]

  ecr_write_actions = [
    "ecr:PutImage",
    "ecr:InitiateLayerUpload",
    "ecr:UploadLayerPart",
    "ecr:CompleteLayerUpload"
  ]

  ecr_lambda_read_actions = [
    "ecr:BatchGetImage",
    "ecr:GetDownloadUrlForLayer"
  ]

  read_access_statements = [
    for arn in var.repository_read_access_arns : {
      Sid    = "AllowReadAccess-${replace(replace(arn, ":", "-"), "/", "-")}"
      Effect = "Allow"
      Principal = {
        AWS = arn
      }
      Action = local.ecr_read_actions
    }
  ]

  read_write_access_statements = [
    for arn in var.repository_read_write_access_arns : {
      Sid    = "AllowReadWriteAccess-${replace(replace(arn, ":", "-"), "/", "-")}"
      Effect = "Allow"
      Principal = {
        AWS = arn
      }
      Action = concat(local.ecr_read_actions, local.ecr_write_actions)
    }
  ]

  lambda_read_access_statements = [
    for lambda_arn in var.repository_lambda_read_access_arns : {
      Sid    = "AllowLambdaReadAccess-${replace(replace(lambda_arn, ":", "-"), "/", "-")}"
      Effect = "Allow"
      Principal = {
        Service = "lambda.amazonaws.com"
      }
      Action = local.ecr_lambda_read_actions
      Condition = {
        StringLike = {
          "aws:sourceArn" = lambda_arn
        }
      }
    }
  ]

  all_policy_statements = concat(
    var.repository_policy_statements,
    local.read_access_statements,
    local.read_write_access_statements,
    local.lambda_read_access_statements
  )
}

