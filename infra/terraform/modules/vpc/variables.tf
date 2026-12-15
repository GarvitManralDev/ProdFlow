variable "name" {
    type = string
    description = "Prefix for every resource name, e.g. prodflow-dev"
}

variable "cidr" {
    type = string
    description = "VPC CIDR block, e.g. 10.20.0.0/16"
}

variable "azs" {
    type = list(string)
    description = "Availability zones: one public and one private subnet in each"
}
