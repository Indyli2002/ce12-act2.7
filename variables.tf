variable "instance_name" {
  description = "EC2 instance name"
  type        = string
  default     = "indy-ec2-ebs"
}

variable "key_name" {
  description = "SSH key pair name"
  type        = string
  default     = "indy-act2.7"
}