
variable "project_name" {
  type    = string
  default = "eks-lab-v4"
}

variable "region" {
  type    = string
  default = "ap-southeast-1"
}

variable "vpc_cidr" {
  type    = string
  default = "10.10.0.0/16"
}

variable "azs" {
  type        = list(string)
  default     = ["ap-southeast-1a", "ap-southeast-1b", "ap-southeast-1c"]
}

variable "private_subnet_cidrs" {
  type    = list(string)
  default = ["10.10.0.0/19", "10.10.32.0/19", "10.10.64.0/19"]
}

variable "public_subnet_cidrs" {
  type    = list(string)
  default = ["10.10.96.0/20", "10.10.112.0/20", "10.10.128.0/20"]
}

variable "nat_gateway_per_az" {
  type        = bool
  default     = true
}

variable "k8s_version" {
  type    = string
  default = "1.32"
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
    instance_types = ["c7i-flex.large"]
    desired_size   = 3
    min_size       = 3
    max_size       = 6
    disk_size_gb   = 50
  }
}
