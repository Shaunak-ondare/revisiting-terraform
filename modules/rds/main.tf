resource "aws_security_group" "rds_sg" {

  name   = "rds-sg"
  vpc_id = var.vpc_id

  ingress {

    from_port = 5432
    to_port   = 5432
    protocol  = "tcp"

    cidr_blocks = [
      "10.0.0.0/16"
    ]
  }

  egress {

    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_db_subnet_group" "db_subgroup" {

  name       = "postgres-subnet-group"
  subnet_ids = var.private_subnet_ids
}

resource "aws_db_instance" "db_instance" {

  identifier = var.db_identifier

  engine         = "postgres"
  engine_version = "17"

  instance_class = "db.t3.micro"

  allocated_storage     = 20
  max_allocated_storage = 100

  db_name  = var.db_name
  username = var.db_username
  password = var.db_password

  publicly_accessible = false
  skip_final_snapshot = true

  db_subnet_group_name = aws_db_subnet_group.db_subgroup.name

  vpc_security_group_ids = [
    aws_security_group.rds_sg.id
  ]

  storage_encrypted = true

  depends_on = [
    aws_db_subnet_group.db_subgroup
  ]
}