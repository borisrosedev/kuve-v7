output "subnet_ids" {
  description = "IDs of the subnets created for the cluster."
  value       = aws_subnet.borisrose_subnet[*].id
}

output "route_table_association_ids" {
  description = "IDs of the route table associations, one per subnet."
  value       = aws_route_table_association.subnet_route_table_association[*].id
}
