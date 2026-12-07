resource "aws_cloudfront_distribution" "main" {
  enabled         = true
  aliases         = ["roboshop-${var.env}.${local.zone_name}"]

  origin {
    domain_name = "frontend-dev.daws88s.shop"
    origin_id   = local.frontend_alb

    custom_origin_config {
      http_port              = 80
      https_port             = 443
      origin_protocol_policy = "https-only"
      origin_ssl_protocols   = ["TLSv1.2"]
    }
  }

  default_cache_behavior {
    target_origin_id       = local.frontend_alb
    viewer_protocol_policy = "https-only"

    allowed_methods = ["GET", "HEAD", "OPTIONS", "PUT","POST","PATCH","DELETE"]
    cached_methods  = ["GET", "HEAD"]

    cache_policy_id = data.aws_cloudfront_cache_policy.cache_disabled.id

  }

  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }

  viewer_certificate {
    acm_certificate_arn      = local.acm_cert_arn
    ssl_support_method       = "sni-only"
    minimum_protocol_version = "TLSv1.2_2021"
  }


  # Cache behavior with precedence 0

  ordered_cache_behavior {
    path_pattern     = "/image/*"
    allowed_methods  = ["GET", "HEAD", "OPTIONS"]
    cached_methods   = ["GET", "HEAD", "OPTIONS"]
    target_origin_id = local.frontend_alb


    cache_policy_id = data.aws_cloudfront_cache_policy.cache_optimized.id
    min_ttl                = 0
    default_ttl            = 86400
    max_ttl                = 31536000
    compress               = true
    viewer_protocol_policy = "https-only"
  }

    ordered_cache_behavior {
    path_pattern     = "/video/*"
    allowed_methods  = ["GET", "HEAD", "OPTIONS"]
    cached_methods   = ["GET", "HEAD", "OPTIONS"]
    target_origin_id = local.frontend_alb


    cache_policy_id = data.aws_cloudfront_cache_policy.cache_optimized.id
    min_ttl                = 0
    default_ttl            = 86400
    max_ttl                = 31536000
    compress               = true
    viewer_protocol_policy = "https-only"


  
  
  }


   ordered_cache_behavior {
    path_pattern     = "/media/*"
    allowed_methods  = ["GET", "HEAD", "OPTIONS"]
    cached_methods   = ["GET", "HEAD", "OPTIONS"]
    target_origin_id = local.frontend_alb


    cache_policy_id = data.aws_cloudfront_cache_policy.cache_optimized.id
    min_ttl                = 0
    default_ttl            = 86400
    max_ttl                = 31536000
    compress               = true
    viewer_protocol_policy = "https-only"

  
  
  }
}


resource "aws_route53_record" "roboshop-record" {
  zone_id = local.zone_id
  name    = "roboshop-${var.env}.${local.zone_name}"   # roboshop-dev.daws88s.shop
  type = "A"
  alias {
     name =   aws_cloudfront_distribution.main.domain_name
     evaluate_target_health = false
     zone_id = aws_cloudfront_distribution.main.hosted_zone_id
  }
}