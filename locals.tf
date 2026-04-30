locals {
  ami_id = {
    amazon-linux = data.aws_ami.amazon_linux.id
    rhel         = data.aws_ami.rhel.id
    ubuntu       = data.aws_ami.ubuntu.id
  }[var.os]

  any_agent_enabled = var.enable_cloudwatch_agent || var.enable_ssm

  ssh_user = {
    amazon-linux = "ec2-user"
    rhel         = "ec2-user"
    ubuntu       = "ubuntu"
  }[var.os]

  user_data = local.any_agent_enabled ? templatefile("${path.module}/templates/userdata.sh.tftpl", {
    enable_cloudwatch_agent = var.enable_cloudwatch_agent
    enable_ssm              = var.enable_ssm
    os                      = var.os
  }) : null
}
