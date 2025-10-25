provider "aws" {
  alias  = "region1-ec2"
  region = "us-east-1"
}

provider "aws" {
  alias  = "region2-ec2"
  region = "us-east-2"
}

resource "aws_instance" "use1_instance" {
  provider      = aws.use1
  ami           = ami-057a9f77fd28e08c5 
  instance_type = "t2.micro"
  tags = {
    Name = "use1-instance"
  }
}

resource "aws_instance" "use2_instance" {
  provider      = aws.use2
  ami           = ami-015627ae848dee040 
  instance_type = "t3.micro"
  tags = {
    Name = "use2-instance"
  }
}