resource "aws_instance" "cloudforge" {
  ami           = local.ubuntu_ami_id
  instance_type = "m7i-flex.large"

  subnet_id = aws_subnet.public.id

  vpc_security_group_ids = [
    aws_security_group.cloudforge.id
  ]

  associate_public_ip_address = true

  iam_instance_profile = aws_iam_instance_profile.cloudforge.name

  # Require secure instance metadata access
  metadata_options {
    http_endpoint               = "enabled"
    http_tokens                 = "required"
    http_put_response_hop_limit = 1
  }

  # Encrypted server storage
  root_block_device {
    volume_type           = "gp3"
    volume_size           = 30
    encrypted             = true
    delete_on_termination = true
  }

  tags = merge(local.common_tags, {
    Name = "cloudforge-k8s-server"
  })

  volume_tags = local.common_tags

  depends_on = [
    aws_iam_role_policy_attachment.ssm,
    aws_route_table_association.public,
    aws_vpc_security_group_egress_rule.web
  ]
}

output "instance_id" {
  description = "CloudForge Kubernetes server instance ID"
  value       = aws_instance.cloudforge.id
}
