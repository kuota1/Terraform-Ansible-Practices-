resource "aws_security_group" "eks_service_sg" {
  name        = "eks-service-sg"
  description = "Allow HTTP"
  vpc_id      = module.vpc.vpc_id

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
output "eks_service_sg_id" {
  description = "ID of the security group used for the EKS managed node group"
  value       = aws_security_group.eks_service_sg.id
}
resource "aws_security_group" "rds"{
  name        = "rds-sg"
  description = "rds security group"
  vpc_id      = module.vpc.vpc_id
  ingress{
    from_port   = 5432
    to_port     = 5432
    protocol    = "tcp"
    security_groups = [aws_security_group.eks_service_sg.id]
    
  }
   egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}