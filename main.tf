data "aws_vpc" "default" {
  default = true
}

data "aws_subnets" "default" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.default.id]
  }
}

resource "aws_security_group" "public_sg" {

  name        = "shaunak_sg"
  description = "sg for ec2"
  vpc_id      = data.aws_vpc.default.id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

module "ec2" {

  source = "./modules/ec2"

  instance_name      = var.instance_name
  instance_type      = var.instance_type

  subnet_id          = data.aws_subnets.default.ids[0]
  security_group_ids = [aws_security_group.public_sg.id]

  key_name           = "shaunak-key"
}

module "vpc" {
  source = "./modules/vpc"

  project_name        = "revision"
  vpc_cidr            = "10.0.0.0/16"

  public_subnet_cidrs = ["10.0.1.0/24","10.0.2.0/24"]
  private_subnet_cidrs = ["10.0.11.0/24","10.0.12.0/24"]

  availability_zones = ["ap-south-1a","ap-south-1b"]
}

module "iam" {
  source = "./modules/iam"

  role_name   = "ec2-role"
  policy_name = "s3-admin-policy"
}

module "rds" {
  source = "./modules/rds"

  db_identifier     = "postgres-db"
  db_name           = "appdb"
  db_username       = "postgres"
  db_password       = var.db_password

  vpc_id            = module.vpc.vpc_id
  private_subnet_ids = module.vpc.private_subnet_ids
}

