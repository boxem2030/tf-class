# 1. NAT Gateway를 위한 고정 공인 IP(EIP) 할당
resource "aws_eip" "terraform-eip" {
  domain = "vpc" # VPC 환경에서 사용할 IP임을 명시
}

# 2. NAT 게이트웨이 생성
resource "aws_nat_gateway" "terraform-ngw" {
  # 위에서 할당받은 고정 IP(EIP)를 NAT에 연결
  allocation_id = aws_eip.terraform-eip.id

  # NAT Gateway는 반드시 'Public 서브넷'에 위치해야 함
  subnet_id     = aws_subnet.terraform-pub-subnet-2a.id

  tags = {
    "Name" = "terraform-ngw"
  }
}