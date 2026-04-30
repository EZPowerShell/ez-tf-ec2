output "ami_id" {
  description = "AMI ID used for the instance."
  value       = module.ec2.ami_id
}

output "instance_id" {
  description = "EC2 instance ID."
  value       = module.ec2.instance_id
}

output "private_ip" {
  description = "Private IP address of the instance."
  value       = module.ec2.private_ip
}

output "private_key_pem" {
  description = "Auto-generated SSH private key (only set when key_name was not provided)."
  value       = module.ec2.private_key_pem
  sensitive   = true
}

output "public_ip" {
  description = "Public IP address of the instance."
  value       = module.ec2.public_ip
}

output "security_group_id" {
  description = "ID of the security group attached to the instance."
  value       = module.ec2.security_group_id
}

output "ssh_user" {
  description = "SSH username for the selected OS."
  value       = module.ec2.ssh_user
}
