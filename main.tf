data "aws_ami" "amazon_linux" {

  most_recent = true

  owners = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }

}

resource "aws_instance" "ec2" {

  ami           = data.aws_ami.amazon_linux.id
  instance_type = "t3.micro"

  key_name = var.key_name

  tags = {
    Name = var.instance_name
  }

}

resource "aws_ebs_volume" "ebs" {

  availability_zone = aws_instance.ec2.availability_zone

  size = 1

  type = "gp3"

  tags = {
    Name = "indy-ebs-volume"
  }

}

resource "aws_volume_attachment" "attach" {

  device_name = "/dev/sdb"

  volume_id = aws_ebs_volume.ebs.id

  instance_id = aws_instance.ec2.id

}