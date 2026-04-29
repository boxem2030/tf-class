# 1. SSL 인증서 생성 요청
resource "aws_acm_certificate" "cert" {
  # 와일드카드(*)를 사용하여 모든 서브도메인(예: www, api)에 적용
  domain_name       = "*.boxem.store"
  validation_method = "DNS" # Route 53을 통한 자동 검증 방식 선택

  tags = {
    Name = "boxem.store-ssl"
  }

  lifecycle {
    # 기존 인증서 삭제 전 새 인증서를 먼저 생성하여 서비스 중단 방지
    create_before_destroy = true
  }
}

# 2. Route 53을 이용한 DNS 인증 레코드 자동 생성
resource "aws_route53_record" "route53_ssl" {
  for_each = {
    for dvo in aws_acm_certificate.cert.domain_validation_options : dvo.domain_name => {
      name   = dvo.resource_record_name
      record = dvo.resource_record_value
      type   = dvo.resource_record_type
    }
  }

  allow_overwrite = true
  name            = each.value.name
  records         = [each.value.record]
  ttl             = 60
  type            = each.value.type
  zone_id         = aws_route53_zone.route53.zone_id
}