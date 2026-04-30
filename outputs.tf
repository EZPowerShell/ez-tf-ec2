output "ami_id" {
  description = "AMI ID used for the instance."
  value       = local.ami_id
}

output "iam_role_arn" {
  description = "ARN of the IAM role attached to the instance. Only set when enable_ssm or enable_cloudwatch_agent is true."
  value       = local.any_agent_enabled ? aws_iam_role.this[0].arn : null
}

output "instance_id" {
  description = "EC2 instance ID."
  value       = aws_instance.this.id
}

output "private_ip" {
  description = "Private IP address of the instance."
  value       = aws_instance.this.private_ip
}

output "private_key_pem" {
  description = "PEM-encoded private key for SSH access. Only set when key_name was not provided. Retrieve with: terraform output -raw private_key_pem"
  value       = var.key_name == null ? tls_private_key.this[0].private_key_pem : null
  sensitive   = true
}

output "public_ip" {
  description = "Public IP address of the instance."
  value       = aws_instance.this.public_ip
}

output "security_group_id" {
  description = "ID of the security group attached to the instance."
  value       = aws_security_group.this.id
}

output "ssh_user" {
  description = "SSH username for the selected OS (ec2-user for Amazon Linux and RHEL, ubuntu for Ubuntu)."
  value       = local.ssh_user
}
