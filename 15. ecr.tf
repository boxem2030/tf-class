# ECR 리포지토리 생성
resource "aws_ecr_repository" "terraform-ecr" {
  name                 = "terraform-ecr"
  
  # 이미지 태그 불변성 설정: 동일한 태그로 이미지를 덮어쓰는 것을 방지
  image_tag_mutability = "IMMUTABLE"

  # 이미지 스캔 설정: 취약점 분석 자동 실행 여부
  image_scanning_configuration {
    scan_on_push = false
  }

  tags = {
    Name = "terraform-ecr"
  }
}