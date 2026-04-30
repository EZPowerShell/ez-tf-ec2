output "instance_id" {
  description = "EC2 instance ID."
  value       = module.ec2.instance_id
}

output "private_ip" {
  description = "Private IP address of the instance."
  value       = module.ec2.private_ip
}

output "private_key_pem" {
  description = "Auto-generated SSH private key. Retrieve with: terraform output -raw private_key_pem"
  value       = module.ec2.private_key_pem
  sensitive   = true
}

output "public_ip" {
  description = "Public IP address of the instance."
  value       = module.ec2.public_ip
}

output "ssh_user" {
  description = "SSH username for the selected OS."
  value       = module.ec2.ssh_user
}
