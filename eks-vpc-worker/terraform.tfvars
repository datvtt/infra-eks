
project_name = "eks-lab-v4"
region       = "ap-southeast-1"

azs = ["ap-southeast-1a", "ap-southeast-1b", "ap-southeast-1c"]

k8s_version = "1.32"

node_group = {
  instance_types = ["c7i-flex.large"]
  desired_size   = 3
  min_size       = 3
  max_size       = 6
  disk_size_gb   = 50
}
