output "cluster_endpoint" {
  description = "EKS cluster endpoint"
  value       = aws_eks_cluster.mlops.endpoint
}

output "cluster_name" {
  description = "EKS cluster name"
  value       = aws_eks_cluster.mlops.name
}

output "cluster_version" {
  description = "EKS cluster Kubernetes version"
  value       = aws_eks_cluster.mlops.version
}

output "vpc_id" {
  description = "VPC ID"
  value       = aws_vpc.mlops.id
}

output "private_subnet_ids" {
  description = "Private subnet IDs"
  value       = aws_subnet.private[*].id
}

output "node_group_name" {
  description = "EKS node group name"
  value       = aws_eks_node_group.workers.node_group_name
}
