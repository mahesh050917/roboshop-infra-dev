data "aws_ssm_parameter" "acm_cert_arn" {
  name        = "/${var.project}/acm_cert_arn"
}

data "aws_route53_zone" "daws88s_zone" {
  name         = "daws88s.shop"
  private_zone = false
}

data "aws_route53_zone" "selected" {
  name         = "daws88s.shop"
  private_zone = false # Set to true for private hosted zones
}

data "aws_ssm_parameter" "frontend_alb_id" {
   name =  "/${var.project}/${var.env}/frontend_alb_id"

}

data "aws_cloudfront_cache_policy" "cache_optimized" {
  id = "658327ea-f89d-4fab-a63d-7e88639e58f6"
}

data "aws_cloudfront_cache_policy" "cache_disabled" {
  id = "4135ea2d-6df8-44a3-9df3-4b5a84be39ad"
}