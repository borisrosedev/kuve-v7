locals {
  cluster_prefix = "${var.author}-${var.env}"
}

resource "aws_eks_cluster" "borisrose_eks_cluster" {
  name = "${local.cluster_prefix}-cluster"

  access_config {
    authentication_mode                         = var.access_config_authentication_mode
    bootstrap_cluster_creator_admin_permissions = true
  }

  role_arn = aws_iam_role.cluster_role.arn
  version  = "1.35"

  vpc_config {
    subnet_ids         = var.cluster_subnet_ids
    security_group_ids = var.sg_ids
  }

  kubernetes_network_config {
    ip_family = "ipv4"

  }

  # remote_network_config {
  #   remote_node_networks {
  #     cidrs = ["172.16.0.0/24"]
  #   }
  #   remote_pod_networks {
  #     cidrs = ["172.16.100.0/24"]
  #   }
  # }

  deletion_protection = var.should_be_protected_from_deletion

  depends_on = [
    aws_iam_role_policy_attachment.cluster_AmazonEKSClusterPolicy,
  ]
  # the dependancy refers to a later-created resource ⬇
}

# 🚀 Creating a role for the cluster

resource "aws_iam_role" "cluster_role" {
  name = "${local.cluster_prefix}-cluster-role"
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = [
          "sts:AssumeRole",
          "sts:TagSession"
        ]
        Effect = "Allow"
        Principal = {
          Service = "eks.amazonaws.com"
        }
      },
    ]
  })
}

# Creating a <-> between an existing policy and the role

resource "aws_iam_role_policy_attachment" "cluster_AmazonEKSClusterPolicy" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKSClusterPolicy"
  role       = aws_iam_role.cluster_role.name
}
