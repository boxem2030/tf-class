terraform {
  # 1. 테라폼 실행 바이너리 버전 제한
  required_version = ">= 1.0.0, <2.0.0"

  required_providers {
    # 2. 사용할 클라우드 공급자(Provider) 지정
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0" # 5.x 대역의 최신 버전 사용
    }
  }
}

provider "aws" {
  # 3. 리소스가 생성될 물리적 위치 설정
  region = "ap-northeast-2" # Asia Pacific (Seoul)
}