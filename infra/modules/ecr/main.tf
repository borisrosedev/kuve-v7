

resource "aws_ecr_repository" "brose_repo" {
  name                 = var.repo_name
  image_tag_mutability = "IMMUTABLE_WITH_EXCLUSION"


  # best practice / avoid latest tag
  image_tag_mutability_exclusion_filter {
    filter      = "latest*"
    filter_type = "WILDCARD"
  }

  encryption_configuration {
    encryption_type = var.encryption_configuration_type
  }

  # ⚠️ no image scanning ( got to be carefull )

  force_delete = var.force_delete_when_existing_images

}
