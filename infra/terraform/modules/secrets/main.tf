resource "aws_secretsmanager_secret" "db" {
    name = "${var.project}/${var.environment}/db"
    description = "Database credentials for the ${var.environment} environment (value set manually)"
    recovery_window_in_days = 0     # delete immediately on destroy, so the name can be reused
}
