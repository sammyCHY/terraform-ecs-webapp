module "ecr" {
  source           = "./modules/ecr"
  repository_name  = "my-webapp"
  environment      = "dev"
}

module "ecs" {
  source             = "./modules/ecs"
  ecr_repository_url = module.ecr.repository_url

  # You must fill these with real values
  cluster_name        = "my-ecs-cluster"
  app_name            = "my-webapp"
  execution_role_arn  = aws_iam_role.ecs_execution_role.arn
  task_role_arn       = aws_iam_role.ecs_task_role.arn
  subnets             = ["subnet-037240211fcf4badd"]
  security_group_id   = aws_security_group.ecs_sg.id
  container_port      = 80
}
