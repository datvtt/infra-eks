
variable "enable_alb_controller" {
  type = bool
}
variable "enable_cluster_autoscaler" {
  type = bool
}
variable "enable_metrics_server" {
  type = bool
}

variable "cluster_name" {
  type = string
}
variable "cluster_oidc_issuer" {
  type = string
}
variable "region" {
  type = string
}

variable "alb_irsa_role_arn" {
  type = string
}
variable "autoscaler_irsa_role_arn" {
  type = string
}
