# 1. AWS 계정 접근을 위한 Access Key ID
variable "AWS_ACCESS_KEY_ID" {
  description = "AWS Access Key ID"
  type        = string
}

# 2. AWS 계정 접근을 위한 Secret Access Key
variable "AWS_SECRET_ACCESS_KEY" {
  description = "AWS Secret Access Key"
  type        = string
  sensitive   = true # 출력 로그에서 값을 숨기기 위한 옵션 (추천)
}