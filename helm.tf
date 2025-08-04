resource "helm_release" "aws_lbc" {
  depends_on = [module.eks_al2023]

  name       = "aws-load-balancer-controller"
  repository = "https://aws.github.io/eks-charts"
  chart      = "aws-load-balancer-controller"

  namespace = aws_eks_pod_identity_association.aws_lbc.namespace

  // This argument ensures Terraform waits for the release to be ready.
  wait = true 

  // Optional: Adjust the timeout for the wait operation.
  timeout = 600 // seconds

  set {
    name  = "clusterName"
    value = aws_eks_pod_identity_association.aws_lbc.cluster_name
  }

  set {
    name  = "serviceAccount.create"
    value = "false"
  }

  set {
    name  = "serviceAccount.name"
    value = aws_eks_pod_identity_association.aws_lbc.service_account
  }
}
