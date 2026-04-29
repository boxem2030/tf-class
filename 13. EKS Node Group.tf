# 1. Node Group IAM Role 생성
resource "aws_iam_role" "terraform-eks-node-group-role" {
  name = "terraform-eks-node-group-role"
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
      },
    ]
  })
}

# 2. IAM Role에 필수 정책 3종 부착
resource "aws_iam_role_policy_attachment" "AmazonEKS_CNI_Policy" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKS_CNI_Policy"
  role       = aws_iam_role.terraform-eks-node-group-role.name
}

resource "aws_iam_role_policy_attachment" "AmazonEC2ContainerRegistryReadOnly" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryReadOnly"
  role       = aws_iam_role.terraform-eks-node-group-role.name
}

resource "aws_iam_role_policy_attachment" "AmazonEKSWorkerNodePolicy" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKSWorkerNodePolicy"
  role       = aws_iam_role.terraform-eks-node-group-role.name
}

# 3. EKS Node Group 생성
resource "aws_eks_node_group" "terraform-eks-node-group" {
  cluster_name    = aws_eks_cluster.terraform-eks-cluster.name
  node_group_name = "terraform-eks-node-group"
  node_role_arn   = aws_iam_role.terraform-eks-node-group-role.arn
  subnet_ids      = [aws_subnet.terraform-pri-subnet-2a.id, aws_subnet.terraform-pri-subnet-2c.id]

  # Cluster Autoscaler 활성화를 위한 필수 태그
  tags = {
    "k8s.io/cluster-autoscaler/enabled"               = "true"
    "k8s.io/cluster-autoscaler/terraform-eks-cluster" = "owned"
  }

  # 노드 스케일링 설정
  scaling_config {
    desired_size = 2
    max_size     = 4
    min_size     = 2
  }

  ami_type       = "AL2023_x86_64_STANDARD" # 최신 Amazon Linux 2023 표준 AMI
  instance_types = ["t3.large"]             # 요청하신 t3.large 사양 유지
  disk_size      = 20                       # EBS 볼륨 크기 (GB)

  # 권한이 완전히 부여된 후 노드 생성을 보장하는 의존성 설정
  depends_on = [
    aws_iam_role_policy_attachment.AmazonEKSWorkerNodePolicy,
    aws_iam_role_policy_attachment.AmazonEC2ContainerRegistryReadOnly,
    aws_iam_role_policy_attachment.AmazonEKS_CNI_Policy
  ]
} 