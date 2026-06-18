resource "local_file" "arcticnet_config" {
  content  = <<-EOT
    Project: ArcticNet
    Environment: Production
    Region: us-east-1
    Cluster: arcticnet-cluster
    Subnets: 10.0.1.0/24, 10.0.2.0/24
    Security Group: arcticnet-research-sg
    S3 Bucket: arcticnet-research-data
  EOT
  filename = "${path.module}/arcticnet-config.txt"
}

resource "local_file" "arcticnet_readme" {
  content  = "ArcticNet Infrastructure provisioned by Terraform"
  filename = "${path.module}/README.txt"
}

resource "local_file" "arcticnet_network" {
  content  = <<-EOT
    VPC CIDR: 10.0.0.0/16
    Public Subnet A: 10.0.1.0/24 (us-east-1a)
    Public Subnet B: 10.0.2.0/24 (us-east-1b)
    Private Subnet A: 10.0.3.0/24 (us-east-1a)
    Internet Gateway: arcticnet-igw
  EOT
  filename = "${path.module}/network-config.txt"
}
