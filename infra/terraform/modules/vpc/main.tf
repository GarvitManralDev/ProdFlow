resource "aws_vpc" "network" {
    cidr_block = var.cidr
    enable_dns_hostnames = true                 # required by EKS: nodes register by DNS name, private API endpoint
    tags = {Name = var.name}
}

resource "aws_internet_gateway" "internet" {
    vpc_id = aws_vpc.network.id
    tags = {Name = var.name}
}

# One public and one private subnet per AZ: 10.20.0.0/24, 10.20.1.0/24 and 10.20.10.0/24, 10.20.11.0/24
resource "aws_subnet" "public" {
    count = length(var.azs)
    vpc_id = aws_vpc.network.id
    cidr_block = cidrsubnet(var.cidr, 8, count.index)
    availability_zone = var.azs[count.index]
    tags = {
        Name = "${var.name}-public-${var.azs[count.index]}"
        "kubernetes.io/role/elb" = "1"          # the load balancer controller puts internet-facing ALBs here (step 6)
    }
}

resource "aws_subnet" "private" {
    count = length(var.azs)
    vpc_id = aws_vpc.network.id
    cidr_block = cidrsubnet(var.cidr, 8, count.index + 10) # +10 so that private subnets don't intersect with public ones
    availability_zone = var.azs[count.index]
    tags = {Name = "${var.name}-private-${var.azs[count.index]}"}
}

# One NAT in the first public subnet: private subnets go out through it
resource "aws_eip" "nat" {
    domain = "vpc"
}

resource "aws_nat_gateway" "nat" {
    allocation_id = aws_eip.nat.id
    subnet_id = aws_subnet.public[0].id
    tags = {Name = var.name}
}

# Public route table: Routes internet-bound traffic directly through the Internet Gateway.
resource "aws_route_table" "public" {
    vpc_id = aws_vpc.network.id
    route {
        cidr_block = "0.0.0.0/0" # Matches all IPv4 destinations not covered by more specific routes.
        gateway_id = aws_internet_gateway.internet.id # Sends matching traffic through the Internet Gateway.
    }
}

# Private route table: Routes internet-bound traffic through the NAT Gateway for outbound internet access.
resource "aws_route_table" "private" {
    vpc_id = aws_vpc.network.id
    route {
        cidr_block = "0.0.0.0/0" # Matches all IPv4 destinations not covered by more specific routes.
        nat_gateway_id = aws_nat_gateway.nat.id # Sends matching traffic through the NAT Gateway before reaching the internet.
    }
}

resource "aws_route_table_association" "public" {
    count = length(var.azs)
    subnet_id = aws_subnet.public[count.index].id
    route_table_id = aws_route_table.public.id
}

resource "aws_route_table_association" "private" {
    count = length(var.azs)
    subnet_id = aws_subnet.private[count.index].id
    route_table_id = aws_route_table.private.id
}
