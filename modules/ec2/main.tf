data "aws_ssm_parameter" "ubuntu_ami" {
  name = "/aws/service/canonical/ubuntu/server/24.04/stable/current/amd64/hvm/ebs-gp3/ami-id"
}

resource "aws_instance" "shaunak_ec2" {

  ami                         = data.aws_ssm_parameter.ubuntu_ami.value
  instance_type               = var.instance_type

  subnet_id                   = var.subnet_id
  vpc_security_group_ids      = var.security_group_ids

  associate_public_ip_address = true
  key_name                    = var.key_name

  tags = {
    Name = "shaunak_ec2"
  }
}