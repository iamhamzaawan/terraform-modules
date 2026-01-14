module "s3_bucket" {
  source = "../../"

  bucket = "my-app-bucket"

  versioning = {
    enabled = true
  }

  bucket_policy_statements = [
    {
      sid    = "AllowCloudFrontAccess"
      effect = "Allow"
      principals = {
        type        = "Service"
        identifiers = ["cloudfront.amazonaws.com"]
      }
      actions   = ["s3:GetObject"]
      resources = ["arn:aws:s3:::my-app-bucket/*"]
      conditions = [
        {
          test     = "StringEquals"
          variable = "AWS:SourceArn"
          values   = ["arn:aws:cloudfront::123456789012:distribution/EDFDVBD632BHDS"]
        }
      ]
    }
  ]

  tags = {
    Environment = "production"
  }
}
