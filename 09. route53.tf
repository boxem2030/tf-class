# Route 53 퍼블릭 호스팅 영역 생성
resource "aws_route53_zone" "route53" {
  # 본인이 소유한 도메인 이름을 입력
  name = "boxem.store"

  comment = "Managed by Terraform - Public Hosted Zone for boxem.store"

  tags = {
    "Name" = "terraform-route53-zone"
  }
}