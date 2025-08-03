variable "vpc_id" {
  type = string
}

variable "ec2_ssh_cidr_blocks" {
  type    = list(string)
  default = ["0.0.0.0/0"]
}