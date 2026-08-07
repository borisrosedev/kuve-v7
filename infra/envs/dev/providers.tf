provider "aws" {
  region = var.region
  default_tags {
    tags = {
      "Environment" = var.env
      "Project"     = var.project
      "Author"      = var.author
    }
  }
}

provider "random" {
}


provider "docker" {
  registry_auth {
    address  = "${var.account_id}.dkr.ecr.${var.region}.amazonaws.com"
    username = ""
    password = ""
  }
}
