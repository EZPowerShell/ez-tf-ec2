module "ec2" {
  source = "../../"

  name      = "my-ec2"
  subnet_id = "subnet-0abc123456789"
  vpc_id    = "vpc-0abc123456789"

  # key_name is optional — omit to auto-generate a key pair named "ez-ec2-key"
  # key_name = "my-existing-key"

  tags = {
    Environment = "dev"
    Team        = "platform"
  }
}
