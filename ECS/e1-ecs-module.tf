module "ecs_fargate" {
    source = "terraform-aws-modules/ecs/aws//modules/cluster"
    version = "6.1.3"
    name = "ecs-fargate-cluster"
     configuration = {
    execute_command_configuration = {
      logging = "OVERRIDE"
      log_configuration = {
        cloud_watch_log_group_name = "/aws/ecs/aws-ec2"
      }
    }
  }


  # Capacity provider
  default_capacity_provider_strategy = {
    FARGATE = {
      weight = 50
      base   = 20
    }
    FARGATE_SPOT = {
      weight = 50
    }
  }

  tags = {
    Name = "ecs-fargate-cluster"
    Environment = "Production"
  }
}