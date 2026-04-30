module "ec2" {
  source = "../../"

  name      = "my-amazon-linux-ec2"
  os        = "amazon-linux"
  subnet_id = "subnet-0abc123456789"
  vpc_id    = "vpc-0abc123456789"

  tags = {
    Environment = "dev"
    Team        = "platform"
  }
}
