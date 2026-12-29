# Warning: Never commit sensitive values like usernames and passwords into source control (GitHub).
# Create RDS MySQL Database
resource "aws_db_instance" "db1" {
  allocated_storage   = 5
  engine              = "mysql"
  instance_class      = "db.t2.micro"
  db_name             = "mydb1"
  username            = var.db_username
  password            = var.db_password
  skip_final_snapshot = true
}