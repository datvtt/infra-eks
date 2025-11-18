variable "project_name" {
  type = string
  default = "eks-v1"
}
variable "vpc_cidr" {
  type = string
  default = "10.0.0.0/16"
}
variable "azs" {
  type = list(string)
  default = ["ap-southeast-1a","ap-southeast-1b","ap-southeast-1c"]
}
variable "private_subnets" {
  type = list(string)
  default = ["10.0.1.0/24","10.0.2.0/24","10.0.3.0/24"]
}
variable "public_subnets" {
  type = list(string)
  default = ["10.0.101.0/24","10.0.102.0/24","10.0.103.0/24"]
}
variable "eks_version" {
  type = string
  default = "1.33"
}
variable "instance_types" {
  type = list(string)
  default = ["t3.small"]
}
variable "desired_size" {
  type    = number
  default = 3
}

variable "min_size" {
  type    = number
  default = 3
}

variable "max_size" {
  type    = number
  default = 6
}
