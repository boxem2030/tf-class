resource "aws_iam_role" "terraform-eks-cluster-role" {
  name = "terraform-eks-cluster-role"

  # Trust Policy: EKS 서비스(eks.amazonaws.com)가 이 역할을 사용할 수 있게 허용
  assume_role_policy = <<POLICY
{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Principal": { "Service": "eks.amazonaws.com" },
      "Action": "sts:AssumeRole"
    }
  ]
}
POLICY
}

# IAM Role에 필수 정책 부착
resource "aws_iam_role_policy_attachment" "terraform-eks-cluster-AmazonEKSClusterPolicy" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKSClusterPolicy" # EKS 기본 권한
  role       = aws_iam_role.terraform-eks-cluster-role.name
}

resource "aws_iam_role_policy_attachment" "terraform-eks-cluster-AmazonEKSVPCResourceController" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKSVPCResourceController" # VPC 리소스 관리 권한
  role       = aws_iam_role.terraform-eks-cluster-role.name
}

# EKS Cluster 생성
resource "aws_eks_cluster" "terraform-eks-cluster" {
  name     = "terraform-eks-cluster"
  role_arn = aws_iam_role.terraform-eks-cluster-role.arn

  vpc_config {
    # 고가용성을 위해 서로 다른 가용영역(2a, 2c)의 프라이빗 서브넷 지정
    subnet_ids              = [aws_subnet.terraform-pri-subnet-2a.id, aws_subnet.terraform-pri-subnet-2c.id]
    endpoint_public_access  = true  # 외부(인터넷)에서 kubectl 접속 허용
    endpoint_private_access = false # VPC 내부 통신 전용 엔드포인트 비활성화
    security_group_ids      = [aws_security_group.terraform-sg-eks-node-group.id]
  }

  # 명시적 의존성: 권한 부착이 완료된 후 클러스터 생성을 시작함
  depends_on = [
    aws_iam_role_policy_attachment.terraform-eks-cluster-AmazonEKSClusterPolicy,
    aws_iam_role_policy_attachment.terraform-eks-cluster-AmazonEKSVPCResourceController,
  ]
}