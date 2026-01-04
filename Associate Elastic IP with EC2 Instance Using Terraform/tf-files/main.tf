resource "aws_instance" "nautilus_ec2" {
  ami           = "ami-0fc5d935ebf8bc3bc"
  instance_type = "t2.micro"

  tags = {
    Name = "nautilus-ec2"
  }
}

resource "aws_eip" "nautilus_eip" {
  instance = aws_instance.nautilus_ec2.id

  tags = {
    Name = "nautilus-eip"
  }
}