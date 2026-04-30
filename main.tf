resource "tls_private_key" "this" {
  count = var.key_name == null ? 1 : 0

  algorithm = "RSA"
  rsa_bits  = 4096
}

resource "aws_key_pair" "this" {
  count = var.key_name == null ? 1 : 0

  key_name   = "ez-ec2-key"
  public_key = tls_private_key.this[0].public_key_openssh

  tags = var.tags
}

resource "aws_security_group" "this" {
  description = "Security group for ${var.name}"
  name        = var.name
  vpc_id      = var.vpc_id

  ingress {
    cidr_blocks = ["0.0.0.0/0"]
    description = "SSH"
    from_port   = 22
    protocol    = "tcp"
    to_port     = 22
  }

  egress {
    cidr_blocks = ["0.0.0.0/0"]
    description = "Allow all outbound"
    from_port   = 0
    protocol    = "-1"
    to_port     = 0
  }

  tags = merge(var.tags, {
    Name = var.name
  })
}

resource "aws_instance" "this" {
  ami                         = local.ami_id
  iam_instance_profile        = local.any_agent_enabled ? aws_iam_instance_profile.this[0].name : null
  instance_type               = "t2.micro"
  key_name                    = var.key_name != null ? var.key_name : aws_key_pair.this[0].key_name
  subnet_id                   = var.subnet_id
  user_data                   = local.user_data
  user_data_replace_on_change = true
  vpc_security_group_ids      = [aws_security_group.this.id]

  metadata_options {
    http_put_response_hop_limit = 1
    http_tokens                 = "required"
    instance_metadata_tags      = "enabled"
  }

  root_block_device {
    encrypted   = true
    volume_size = 8
    volume_type = "gp3"

    tags = merge(var.tags, {
      Name = var.name
    })
  }

  tags = merge(var.tags, {
    Name = var.name
  })
}
