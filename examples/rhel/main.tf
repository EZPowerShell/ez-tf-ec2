module "ec2" {
  source = "../../"

  name      = "my-rhel-ec2"
  os        = "rhel"
  subnet_id = "subnet-0abc123456789"
  vpc_id    = "vpc-0abc123456789"

  tags = {
    Environment = "dev"
    Team        = "platform"
  }
}
