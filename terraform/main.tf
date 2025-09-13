# Configure the required providers
provider "aws" {
  region = "us-east-1"
}

# VPC Configuration
resource "aws_vpc" "main" {
  cidr_block = "10.0.0.0/16"
  
  tags = {
    Name = "gestion-client-vpc"
  }
}

# Database subnet group
resource "aws_db_subnet_group" "database" {
  name       = "gestion-client-db-subnet"
  subnet_ids = aws_subnet.database[*].id

  tags = {
    Name = "gestion-client Database subnet group"
  }
}

# RDS Instance
resource "aws_db_instance" "postgres" {
  identifier           = "gestion-client-db"
  allocated_storage    = 20
  storage_type        = "gp2"
  engine              = "postgres"
  engine_version      = "13.7"
  instance_class      = "db.t3.micro"
  username            = "dbadmin"
  password            = "changeme123" # Should be replaced with a secure password management solution

  skip_final_snapshot = true

  tags = {
    Name = "gestion-client-database"
  }
}