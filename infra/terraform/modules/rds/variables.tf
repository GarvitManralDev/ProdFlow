variable "name" {
    type = string
    description = "Database identifier and name prefix, e.g. prodflow-dev"
}

variable "vpc_id" {
    type = string
    description = "VPC for the database's security group"
}

variable "subnet_ids" {
    type = list(string)
    description = "Private subnets the database may be placed in (at least 2 AZs)"
}

variable "allowed_security_group_ids" {
    type = list(string)
    description = "Security groups allowed to connect on 5432, e.g. the EKS cluster's"
}

variable "db_secret_name" {
    type = string
    description = "Secrets Manager secret holding {\"username\", \"password\"}, e.g. prodflow/dev/db"
}

variable "instance_class" {
    type = string
    description = "Instance size, e.g. db.t4g.micro"
}
