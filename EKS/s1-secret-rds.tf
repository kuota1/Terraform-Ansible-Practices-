# secrets-rds.tf (con generación de password)
resource "random_password" "db_password" {
  length           = 24
  special          = true
  
}

resource "aws_secretsmanager_secret" "db_credentials" {
  name        = "dev-db-credentials"
  description = "Credenciales para la base de datos Postgres"
}

resource "aws_secretsmanager_secret_version" "db_credentials_version" {
  secret_id     = aws_secretsmanager_secret.db_credentials.id
  secret_string = jsonencode({
    username = var.db_username
    password = random_password.db_password.result
  })
}