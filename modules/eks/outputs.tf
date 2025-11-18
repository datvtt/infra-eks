
output "cluster_name" {
  value = aws_eks_cluster.this.name
}

output "cluster_endpoint" {
  value = data.aws_eks_cluster.this.endpoint
}

output "cluster_ca" {
  value = data.aws_eks_cluster.this.certificate_authority[0].data
}

output "cluster_token" {
  value     = data.aws_eks_cluster_auth.this.token
  sensitive = true
}

output "oidc_issuer" {
  value = aws_eks_cluster.this.identity[0].oidc[0].issuer
}

output "alb_irsa_role_arn" {
  value = aws_iam_role.alb.arn
}

output "autoscaler_irsa_role_arn" {
  value = aws_iam_role.autoscaler.arn
}
