# 1. RDS 서브넷 그룹 생성 (고가용성을 위한 멀티 AZ 배치용)
resource "aws_db_subnet_group" "terraform-rds-subnet-group" {
  name       = "terraform-rds-subnet-group"
  subnet_ids = [aws_subnet.terraform-pri-subnet-2a.id, aws_subnet.terraform-pri-subnet-2c.id]

  tags = {
    Name = "terraform-rds-subnet-group"
  }
}

# 2. MariaDB Parameter Group 설정 (Timezone 및 한글 설정)
resource "aws_db_parameter_group" "terraform-mariadb-parameter-group" {
  name        = "terraform-mariadb-parameter-group"
  family      = "mariadb10.11" # 사용 엔진 버전에 맞춰 설정
  description = "Custom parameter group for MariaDB"

  # 각 파라미터는 반드시 개별 블록으로 작성해야 오류가 발생하지 않습니다.
  parameter {
    name  = "max_connections"
    value = "150"
  }

  parameter {
    name  = "time_zone"
    value = "Asia/Seoul"
  }

  parameter {
    name  = "character_set_client"
    value = "utf8mb4"
  }

  parameter {
    name  = "character_set_connection"
    value = "utf8mb4"
  }

  parameter {
    name  = "character_set_database"
    value = "utf8mb4"
  }

  parameter {
    name  = "character_set_filesystem"
    value = "utf8mb4"
  }

  parameter {
    name  = "character_set_results"
    value = "utf8mb4"
  }

  parameter {
    name  = "character_set_server"
    value = "utf8mb4"
  }

  parameter {
    name  = "collation_connection"
    value = "utf8mb4_unicode_ci"
  }

  parameter {
    name  = "collation_server"
    value = "utf8mb4_unicode_ci"
  }

  parameter {
    name  = "binlog_format"
    value = "ROW"
  }
}

# 3. RDS 인스턴스 생성
resource "aws_db_instance" "terraform-mariadb-rds" {
  identifier_prefix    = "terraform-mariadb-rds"
  allocated_storage    = 10
  engine               = "mariadb"
  engine_version       = "10.11"
  instance_class       = "db.t3.micro" # 프리티어 가능 사양
  db_name              = "terraform_mariadb_rds"
  username             = "root"
  password             = "Password1234" 

  # 리소스 참조 방식을 사용하여 파라미터 그룹이 먼저 생성되도록 보장
  parameter_group_name = aws_db_parameter_group.terraform-mariadb-parameter-group.name
  
  db_subnet_group_name   = aws_db_subnet_group.terraform-rds-subnet-group.name
  vpc_security_group_ids = [aws_security_group.terraform-sg-rds.id]
  
  skip_final_snapshot  = true # 테스트 환경이므로 삭제 시 스냅샷 생략

  tags = {
    Name = "terraform-mariadb-rds"
  }
}