variable "name" { type = string }
variable "vpc_id" { type = string }
variable "private_subnets" { type = list(string) }
variable "client_sg" { type = string }

resource "aws_security_group" "this" {
  name_prefix = "${var.name}-db-"
  description = "Database: PostgreSQL from the web servers only"
  vpc_id      = var.vpc_id
  ingress {
    description     = "PostgreSQL from web servers"
    from_port       = 5432
    to_port         = 5432
    protocol        = "tcp"
    security_groups = [var.client_sg]
  }
}

resource "aws_db_subnet_group" "this" {
  name_prefix = "${var.name}-"
  subnet_ids  = var.private_subnets
}

resource "aws_db_instance" "this" {
  identifier_prefix       = "${var.name}-"
  engine                  = "postgres"
  engine_version          = "16"
  instance_class          = "db.t3.micro"
  allocated_storage       = 20
  storage_encrypted       = true
  db_name                 = "app"
  username                = "app"
  db_subnet_group_name    = aws_db_subnet_group.this.name
  vpc_security_group_ids  = [aws_security_group.this.id]
  backup_retention_period = 7

  # AWS makes the password and keeps it in Secrets Manager, so it never appears in code or state.
  manage_master_user_password = true

  # Right for a demo you tear down. For real data, set this to false and turn on deletion_protection.
  skip_final_snapshot = true
}

output "host" { value = aws_db_instance.this.address }
output "secret_arn" { value = aws_db_instance.this.master_user_secret[0].secret_arn }
