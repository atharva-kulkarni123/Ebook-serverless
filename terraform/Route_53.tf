
resource "aws_route53_record" "acm_validation_record" {
  depends_on = [ aws_s3_bucket_policy.inline_policy]
  
  for_each = {
    for dvo in aws_acm_certificate.public_certificate.domain_validation_options :
    dvo.domain_name => {
      name   = dvo.resource_record_name
      type   = dvo.resource_record_type
      record = dvo.resource_record_value
    }
  }

  zone_id = var.route53_zone_id
  name    = each.value.name
  type    = each.value.type
  ttl     = 300
  records = [each.value.record]
}

resource "aws_acm_certificate_validation" "public_certificate_validation" {
  certificate_arn = aws_acm_certificate.public_certificate.arn

  validation_record_fqdns = [
    for record in aws_route53_record.acm_validation_record :
    record.fqdn
  ]
}

