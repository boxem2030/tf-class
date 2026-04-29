# S3 버킷 생성
resource "aws_s3_bucket" "ldcc-as-demo" {
  # 버킷 이름 (전 세계 AWS 사용자 중 중복되지 않는 고유한 이름이어야 함)
  bucket = "ldcc-as-boxem"

  # 리소스 식별을 위한 태깅 (권장)
  tags = {
    Name        = "ldcc-as-powermct"
    Environment = "Dev"
  }
}