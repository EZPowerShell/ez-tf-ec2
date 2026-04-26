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
