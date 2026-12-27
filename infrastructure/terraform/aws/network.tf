locals {
  common_tags = {
    Project     = "CloudForge"
    Environment = "lab"
    ManagedBy   = "Terraform"
  }
}

# Find an availability zone offering our intended EC2 type
data "aws_ec2_instance_type_offerings" "cloudforge" {
  location_type = "availability-zone"

  filter {
    name   = "instance-type"
    values = ["m7i-flex.large"]
  }
}

# Create an isolated network
resource "aws_vpc" "cloudforge" {
  cidr_block           = "10.60.0.0/16"
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = merge(local.common_tags, {
    Name = "cloudforge-vpc"
  })
}

# Create a subnet for the Kubernetes server
resource "aws_subnet" "public" {
  vpc_id                  = aws_vpc.cloudforge.id
  cidr_block              = "10.60.1.0/24"
  availability_zone       = sort(data.aws_ec2_instance_type_offerings.cloudforge.locations)[0]
  map_public_ip_on_launch = false

  tags = merge(local.common_tags, {
    Name = "cloudforge-public-subnet"
  })
}

# Create an Internet Gateway
resource "aws_internet_gateway" "cloudforge" {
  vpc_id = aws_vpc.cloudforge.id

  tags = merge(local.common_tags, {
    Name = "cloudforge-igw"
  })
}

# Create a public route table
resource "aws_route_table" "public" {
  vpc_id = aws_vpc.cloudforge.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.cloudforge.id
  }

  tags = merge(local.common_tags, {
    Name = "cloudforge-public-rt"
  })
}

# Associate the route table with the subnet
resource "aws_route_table_association" "public" {
  subnet_id      = aws_subnet.public.id
  route_table_id = aws_route_table.public.id
}
