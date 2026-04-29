# 1. 라우팅 테이블 생성 (Public/Private 분리)
resource "aws_route_table" "terraform-pub-rt" {
  vpc_id = aws_vpc.terraform-vpc.id
  tags   = { "Name" = "terraform-pub-rt" }
}

resource "aws_route_table" "terraform-pri-rt" {
  vpc_id = aws_vpc.terraform-vpc.id
  tags   = { "Name" = "terraform-pri-rt" }
}

# 2. 라우팅 규칙 정의 (Routing)
# Public: 모든 트래픽(0.0.0.0/0)을 인터넷 게이트웨이(IGW)로 전송
resource "aws_route" "terraform-pub-rt" {
  route_table_id         = aws_route_table.terraform-pub-rt.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.terraform-igw.id
}

# Private: 모든 트래픽(0.0.0.0/0)을 NAT 게이트웨이(NGW)로 전송
resource "aws_route" "terraform-pri-rt" {
  route_table_id         = aws_route_table.terraform-pri-rt.id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = aws_nat_gateway.terraform-ngw.id
}

# 3. 명시적 서브넷 연결 (Association)
# 각 서브넷이 어떤 라우팅 규칙을 따를지 결정
resource "aws_route_table_association" "terraform-pub-rt-associate-2a" {
  subnet_id      = aws_subnet.terraform-pub-subnet-2a.id
  route_table_id = aws_route_table.terraform-pub-rt.id
}

resource "aws_route_table_association" "terraform-pub-rt-associate-2c" {
  subnet_id      = aws_subnet.terraform-pub-subnet-2c.id
  route_table_id = aws_route_table.terraform-pub-rt.id
}

resource "aws_route_table_association" "terraform-pri-rt-associate-2a" {
  subnet_id      = aws_subnet.terraform-pri-subnet-2a.id
  route_table_id = aws_route_table.terraform-pri-rt.id
}

resource "aws_route_table_association" "terraform-pri-rt-associate-2c" {
  subnet_id      = aws_subnet.terraform-pri-subnet-2c.id
  route_table_id = aws_route_table.terraform-pri-rt.id
}