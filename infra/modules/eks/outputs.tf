output "cluster_arn" {
  description = "ARN of the cluster."
  value       = aws_eks_cluster.borisrose_eks_cluster.arn
}

output "cluster_certification_authority" {
  description = "Attribute block containing certificate-authority-data for the cluster"
  value       = aws_eks_cluster.borisrose_eks_cluster.certificate_authority
}

output "cluster_id_name" {
  description = "Name of the cluster."
  value       = aws_eks_cluster.borisrose_eks_cluster.id
}


output "cluster_identity" {
  description = "Attribute block containing identity provider information for your cluster."
  value       = aws_eks_cluster.borisrose_eks_cluster.identity
}

output "cluster_platform_version" {
  description = "platform_version - Platform version for the cluster."
  value       = aws_eks_cluster.borisrose_eks_cluster.platform_version
}

output "cluster_status" {
  description = "Status of the EKS cluster. One of CREATING, ACTIVE, DELETING, FAILED."
  value       = aws_eks_cluster.borisrose_eks_cluster.status
}

output "cluster_tags_all" {
  description = "Map of tags assigned to the resource, including those inherited from the provider default_tags configuration block."
  value       = aws_eks_cluster.borisrose_eks_cluster.tags_all

}
