project          = "prodflow"
environment      = "dev"
account_id       = "528757820873"
aws_region       = "ap-south-1"
github_owner     = "GarvitManralDev"
github_repo      = "ProdFlow"

vpc_cidr           = "10.20.0.0/16"
azs                = ["ap-south-1a", "ap-south-1b"]

kubernetes_version  = "1.34"                         # a current one: aws eks describe-cluster-versions
node_capacity_type  = "SPOT"                         # cost: ~70% cheaper, can be interrupted
node_instance_types = ["t3.medium", "t3a.medium"]    # two types = more spot pools
node_desired_size   = 2
node_min_size       = 1
node_max_size       = 4

db_instance_class = "db.t4g.micro"
