variable "instance_name" {
description = "EC2 instance name"
type = string
default = "indy-ec2-ebs"
}

variable "key_name" {
description = "Existing EC2 key pair"
type = string
default = "indy-key-pair"
}