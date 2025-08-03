output "db_instance_id" {
  value = aws_db_instance.postgres.id
}

output "db_endpoint" {
  value = aws_db_instance.postgres.endpoint
}

output "db_subnet_group_name" {
  value = aws_db_subnet_group.default.name
}