# Read the password at apply time only: ephemeral values are never written to state.
ephemeral "aws_secretsmanager_secret_version" "db" {
    secret_id = var.db_secret_name
}

# Which private subnets RDS may place the database in.
resource "aws_db_subnet_group" "database" {
    name = var.name
    subnet_ids = var.subnet_ids
}

# Firewall: only Postgres (5432), only from the allowed security groups.
resource "aws_security_group" "database" {
    name = "${var.name}-db"
    vpc_id = var.vpc_id

    ingress {
        description = "Postgres from this environment's EKS pods and nodes"
        from_port = 5432
        to_port = 5432
        protocol = "tcp"
        security_groups = var.allowed_security_group_ids
    }
}

resource "aws_db_instance" "database" {
    identifier = var.name
    engine = "postgres"
    engine_version = "16"
    instance_class = var.instance_class
    allocated_storage = 20

    db_name = "prodflow"
    username = "prodflow"
    password_wo = jsondecode(ephemeral.aws_secretsmanager_secret_version.db.secret_string)["password"]   # sent to AWS, never stored in state
    password_wo_version = 1             # required with password_wo;

    db_subnet_group_name = aws_db_subnet_group.database.name
    vpc_security_group_ids = [aws_security_group.database.id]
    publicly_accessible = false
    skip_final_snapshot = true          # dev: terraform destroy deletes it without a snapshot
}
