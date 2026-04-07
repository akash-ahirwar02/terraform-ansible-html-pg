variable "region" {
  default = "ap-south-1"  # Mumbai region
}

variable "ami_id" {
  default = "ami-05d2d839d4f73aafb"  # Ubuntu 22.04 Mumbai
}

variable "instance_type" {
  default = "t3.small"  # Free tier
}

variable "key_name" {
  description = "server-key"
  default = "mykey"
}
