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
variable "node_group" {
  type = object({
    instance_types = list(string)
    desired_size   = number
    min_size       = number
    max_size       = number
    disk_size_gb   = number
  })
  default = {
    instance_types = ["t3.small"]
    desired_size   = 3
    min_size       = 3
    max_size       = 6
    disk_size_gb   = 50
  }
}

