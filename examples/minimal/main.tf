module "ec2" {
  source = "../../"

  subnet_id = "subnet-0abc123456789"
  vpc_id    = "vpc-0abc123456789"
}
