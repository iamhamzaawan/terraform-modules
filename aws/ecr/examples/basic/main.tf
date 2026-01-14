module "ecr" {
  source = "../../"

  repository_name = "my-app"

  image_tag_mutability = "MUTABLE"

  tags = {
    Environment = "production"
  }
}
