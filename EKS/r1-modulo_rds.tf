resource "aws_db_subnet_group" "this" {
  name       = "rds-private-subnets"
  subnet_ids = module.vpc.database_subnets
}

resource "aws_db_instance" "pg" {
  identifier              = "dev-pg"
  engine                  = "postgres"
  engine_version          = "15"
  instance_class          = "db.t4g.micro"
  allocated_storage       = 20
  db_subnet_group_name    = aws_db_subnet_group.this.name
  vpc_security_group_ids  = [aws_security_group.rds.id]
  username                = var.db_username 
  password                = var.db_password 
  skip_final_snapshot     = true
  publicly_accessible     = false
  backup_retention_period = 7
  multi_az                = false
  delete_automated_backups = true
  tags = {
    Project = "dev"
}
}

output "db_secret_arn" {
  value       = aws_secretsmanager_secret.db_credentials.arn
  description = "ARN del secret con las credenciales de la DB"
  sensitive   = true
}