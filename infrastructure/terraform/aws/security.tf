resource "aws_security_group" "cloudforge" {
  name        = "cloudforge-server-sg"
  description = "Security group for CloudForge Kubernetes server"
  vpc_id      = aws_vpc.cloudforge.id

  tags = merge(local.common_tags, {
    Name = "cloudforge-server-sg"
  })
}

# Allow outbound HTTP and HTTPS for packages, images and SSM
resource "aws_vpc_security_group_egress_rule" "web" {
  for_each = toset(["80", "443"])

  security_group_id = aws_security_group.cloudforge.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "tcp"
  from_port         = tonumber(each.value)
  to_port           = tonumber(each.value)
}

# IAM role for the EC2 server
resource "aws_iam_role" "ec2_ssm" {
  name = "cloudforge-ec2-ssm-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
      }
    ]
  })

  tags = local.common_tags
}

# Allow the server to communicate with Systems Manager
resource "aws_iam_role_policy_attachment" "ssm" {
  role       = aws_iam_role.ec2_ssm.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

# Associate the IAM role with EC2
resource "aws_iam_instance_profile" "cloudforge" {
  name = "cloudforge-ec2-profile"
  role = aws_iam_role.ec2_ssm.name

  tags = local.common_tags
}
