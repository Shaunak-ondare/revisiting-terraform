output "db_endpoint" {
  value = aws_db_instance.db_instance.endpoint
}

output "db_arn" {
  value = aws_db_instance.db_instance.arn
}

output "db_name" {
  value = aws_db_instance.db_instance.db_name
}

output "security_group_id" {
  value = aws_security_group.rds_sg.id
}
