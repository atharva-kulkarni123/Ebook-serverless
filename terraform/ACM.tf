resource "aws_acm_certificate" "public_certificate" {
   domain_name      = var.domain_name  

  validation_method = "DNS"
  key_algorithm     = "RSA_2048"

  lifecycle { 
    create_before_destroy = true
  }
}