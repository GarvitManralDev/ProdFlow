output "endpoint" {
    description = "Database hostname, e.g. prodflow-dev.xxxx.ap-south-1.rds.amazonaws.com"
    value = aws_db_instance.database.address
}
