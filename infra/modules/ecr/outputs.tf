output "repo_arn" {
  description = "Full ARN of the repository"
  value       = aws_ecr_repository.brose_repo.arn
}

output "repo_url" {
  description = "The URL of the repository (in the form aws_account_id.dkr.ecr.region.amazonaws.com/repositoryName)."
  value       = aws_ecr_repository.brose_repo.repository_url
}

output "registory_id" {
  description = "The registry ID where the repository was created"
  value       = aws_ecr_repository.brose_repo.registry_id
}


output "repo_tags" {
  description = "A map of tags assigned to the resource, including those inherited from the provider default_tags configuration block."
  value       = aws_ecr_repository.brose_repo.tags
}
