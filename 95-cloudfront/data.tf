

data "aws_route53_zone" "daws88s_zone" {
  name         = "daws88s.shop"
  private_zone = false
}

data "aws_route53_zone" "selected" {
  name         = "daws88s.shop"
  private_zone = false # Set to true for private hosted zones
}

data "aws_ssm_parameter" "fronted_alb_id" {
   name =  "/${var.project}/${var.env}/frontend_alb_id"

}