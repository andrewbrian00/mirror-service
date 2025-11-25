variable "aws_region" {
  type    = string
  default = "ap-southeast-1"
}

variable "instance_type" {
  type    = string
  default = "t3.micro"
}

variable "key_name" {
  type = string
}

variable "public_ssh_key_path" {
  type = string
}

variable "my_ip_cidr" {
  type    = string
  default = "0.0.0.0/0"
}