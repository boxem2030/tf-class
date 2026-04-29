# 1. 인터넷 게이트웨이(IGW) 생성 및 VPC 연결
resource "aws_internet_gateway" "terraform-igw" {
  # 대상 VPC 지정 (앞서 생성한 vpc id 참조)
  vpc_id = aws_vpc.terraform-vpc.id

  # 리소스 식별을 위한 태깅
  tags = {
    "Name" = "terraform-vpc-igw"
  }
}