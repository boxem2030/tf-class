# 1. SSH 키 쌍 생성
resource "tls_private_key" "ssh_key" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

# 2. AWS Key Pair 등록
resource "aws_key_pair" "generated_key" {
  key_name   = "myAWSkey" 
  public_key = tls_private_key.ssh_key.public_key_openssh
}

# 3. 로컬에 프라이빗 키 저장 (기존 키와 겹치지 않게 이름 변경 권장)
resource "local_file" "private_key_pem" {
  filename        = "${path.module}/myAWSkey.pem" # 현재 디렉토리에 저장하여 관리 용이성 증대
  content  = tls_private_key.ssh_key.private_key_pem
  file_permission = "0400" # 읽기 권한만 부여 (SSH 보안 요구사항)
}