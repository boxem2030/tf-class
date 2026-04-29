# 최신 AMI 및 gp3 볼륨이 적용된 Bastion EC2 Instance
resource "aws_instance" "terraform-pub-ec2-bastion-2a" {
  # Amazon Linux 2023 AMI (ap-northeast-2 기준 최신 ID 예시)
  ami                         = "ami-040c33c6a51fd5d96" 
  instance_type               = "t2.micro"
  vpc_security_group_ids      = [aws_security_group.terraform-sg-bastion.id]
  subnet_id                   = aws_subnet.terraform-pub-subnet-2a.id
  key_name = aws_key_pair.generated_key.key_name
  associate_public_ip_address = true

  # 루트 볼륨 설정: 최신 gp3 타입 적용
  root_block_device {
    volume_size = "8"
    volume_type = "gp3" # gp2 대비 가성비 및 성능 우수
    iops        = 3000  # gp3 기본 제공 성능
    throughput  = 125   # gp3 기본 제공 성능
    tags = {
      "Name" = "terraform-pub-ec2-bastion-2a-root"
    }
  }

  tags = {
    "Name" = "terraform-pub-ec2-bastion-2a"
  }
}