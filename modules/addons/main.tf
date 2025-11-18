
locals {
  ns_kube_system = "kube-system"
}

resource "kubernetes_service_account" "alb" {
  count = var.enable_alb_controller ? 1 : 0

  metadata {
    name      = "aws-load-balancer-controller"
    namespace = local.ns_kube_system
    annotations = {
      "eks.amazonaws.com/role-arn" = var.alb_irsa_role_arn
    }
    labels = {
      app = "aws-load-balancer-controller"
    }
  }
}

resource "helm_release" "alb" {
  count      = var.enable_alb_controller ? 1 : 0
  name       = "aws-load-balancer-controller"
  repository = "https://aws.github.io/eks-charts"
  chart      = "aws-load-balancer-controller"
  namespace  = local.ns_kube_system

  wait              = true
  timeout           = "900"
  cleanup_on_fail   = true
  dependency_update = true
  depends_on        = [kubernetes_service_account.alb]

  set {
    name  = "clusterName"
    value = var.cluster_name
  }
  set {
    name  = "region"
    value = var.region
  }
  set {
    name  = "serviceAccount.create"
    value = "false"
  }
  set {
    name  = "serviceAccount.name"
    value = kubernetes_service_account.alb[0].metadata[0].name
  }
}

resource "helm_release" "metrics_server" {
  count      = var.enable_metrics_server ? 1 : 0
  name       = "metrics-server"
  repository = "https://kubernetes-sigs.github.io/metrics-server/"
  chart      = "metrics-server"
  namespace  = local.ns_kube_system

  wait              = true
  timeout           = "600"
  cleanup_on_fail   = true
  dependency_update = true
}

resource "kubernetes_service_account" "autoscaler" {
  count = var.enable_cluster_autoscaler ? 1 : 0

  metadata {
    name      = "cluster-autoscaler"
    namespace = local.ns_kube_system
    annotations = {
      "eks.amazonaws.com/role-arn" = var.autoscaler_irsa_role_arn
    }
    labels = {
      app = "cluster-autoscaler"
    }
  }
}

resource "helm_release" "cluster_autoscaler" {
  count      = var.enable_cluster_autoscaler ? 1 : 0
  name       = "cluster-autoscaler"
  repository = "https://kubernetes.github.io/autoscaler"
  chart      = "cluster-autoscaler"
  namespace  = local.ns_kube_system

  wait              = true
  timeout           = "600"
  cleanup_on_fail   = true
  dependency_update = true
  depends_on        = [kubernetes_service_account.autoscaler]

  set {
    name  = "autoDiscovery.clusterName"
    value = var.cluster_name
  }
  set {
    name  = "rbac.serviceAccount.create"
    value = "false"
  }
  set {
    name  = "rbac.serviceAccount.name"
    value = kubernetes_service_account.autoscaler[0].metadata[0].name
  }
}
