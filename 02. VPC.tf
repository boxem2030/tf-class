# 가상 네트워크(VPC) 생성
resource "aws_vpc" "terraform-vpc" {
  # 1. 네트워크 대역폭 설정 (최대 65,536개의 IP 주소 확보)
  cidr_block           = "10.250.0.0/16"

  # 2. DNS 관련 설정 (관리형 서비스 및 통신을 위한 필수 옵션)
  enable_dns_support   = true
  enable_dns_hostnames = true

  # 3. 리소스 식별을 위한 태깅
  tags = {
    "Name" = "terraform-vpc"
  }
}