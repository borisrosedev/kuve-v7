terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"

    }

    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 4.5.0"
    }

    random = {
      source  = "hashicorp/random"
      version = "3.9.0"
    }
  }

  required_version = ">= 1.3"
}
