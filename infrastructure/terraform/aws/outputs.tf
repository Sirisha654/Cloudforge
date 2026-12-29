output "vpc_id" {
  description = "CloudForge VPC ID"
  value       = aws_vpc.cloudforge.id
}

output "public_subnet_id" {
  description = "CloudForge public subnet ID"
  value       = aws_subnet.public.id
}

output "availability_zone" {
  description = "CloudForge deployment availability zone"
  value       = aws_subnet.public.availability_zone
}
