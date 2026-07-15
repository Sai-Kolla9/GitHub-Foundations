module "router-usingvpclink" {
  source          = "../../../terraform/modules/apigateway/apigateway-update"
  target_arns     = [aws_alb.main.arn]
  env_short_name  = var.env_short_name
  nlb_url         = aws_alb.main.dns_name
  lambda_uri      = module.router-lambda.lambda_uri
  domain_name         = var.domain_name
  lambda_name         = module.router-lambda.lambda_name
}

