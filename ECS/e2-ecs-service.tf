module "ecs_service" {
  source = "terraform-aws-modules/ecs/aws//modules/service"
  name   = "ecs-service"

  cluster_arn = module.ecs_fargate.cluster_arn
  launch_type = "FARGATE"

  cpu    = 512
  memory = 1024

  desired_count = 1

  subnet_ids         = module.vpc.private_subnets
  security_group_ids = [aws_security_group.ecs_service_sg.id] 

  container_definitions = {
    ecs-sample = {
      cpu       = 512
      memory    = 1024
      essential = true
      image     = "public.ecr.aws/aws-containers/ecsdemo-frontend:776fd50"
      portMappings = [
        {
          name          = "ecs-sample"
          containerPort = 80
          protocol      = "tcp"
        }
      ]
    }
  }

  enable_execute_command = true

  tags = {
    Environment = "dev"
    Terraform   = "true"
  }
}
