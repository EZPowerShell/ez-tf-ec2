output "instance_id" {
  description = "EC2 instance ID"
  value       = aws_instance.this.id
}

output "public_ip" {
  description = "Public IP address of the instance"
  value       = aws_instance.this.public_ip
}

output "private_ip" {
  description = "Private IP address of the instance"
  value       = aws_instance.this.private_ip
}

output "security_group_id" {
  description = "ID of the security group attached to the instance"
  value       = aws_security_group.this.id
}

output "ami_id" {
  description = "AMI ID used for the instance"
  value       = data.aws_ami.amazon_linux.id
}

output "private_key_pem" {
  description = "PEM-encoded private key for SSH access. Only set when key_name was not provided. Retrieve with: terraform output -raw private_key_pem"
  value       = var.key_name == null ? tls_private_key.this[0].private_key_pem : null
  sensitive   = true
}