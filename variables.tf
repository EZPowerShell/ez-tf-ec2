variable "enable_cloudwatch_agent" {
  description = "Install and start the CloudWatch agent to ship memory and disk metrics. Attaches CloudWatchAgentServerPolicy to the instance role."
  type        = bool
  default     = false
}

variable "enable_ssm" {
  description = "Install and enable the SSM agent to allow Session Manager shell access without port 22. Attaches AmazonSSMManagedInstanceCore to the instance role."
  type        = bool
  default     = false
}

variable "key_name" {
  description = "EC2 key pair name for SSH access. If null, a key pair named 'ez-ec2-key' is created automatically."
  type        = string
  default     = null
}

variable "name" {
  description = "Name prefix applied to all resources."
  type        = string
  default     = "ez-ec2"
}

variable "os" {
  description = "Operating system for the EC2 instance. Pulls the latest AMI automatically. One of: amazon-linux, rhel, ubuntu."
  type        = string
  default     = "amazon-linux"

  validation {
    condition     = contains(["amazon-linux", "rhel", "ubuntu"], var.os)
    error_message = "os must be one of: amazon-linux, rhel, ubuntu."
  }
}

variable "subnet_id" {
  description = "Subnet ID where the instance will be launched."
  type        = string
}

variable "tags" {
  description = "Map of additional tags to apply to all taggable resources."
  type        = map(string)
  default     = {}
}

variable "vpc_id" {
  description = "VPC ID where the instance will be launched."
  type        = string
}
