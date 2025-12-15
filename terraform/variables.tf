variable "region" {
  description = "Region name"
  type = string
}

variable "access_key" {
  description = "Access key"
  type = string
}

variable "secret_key" {
  description = "Secret key"
  type = string
}
variable "s3_bucket_name" {
  description = "S3 Bucket Name"
  type        = string
}

variable "receiver_mail" {
  description = "mail on which emails will be received"
  type        = string
}

variable "sender_mail" {
  description = "mail through which emails will be sent"
  type        = string
}

variable "route53_zone_id" {
  description = "Zone Id"
  type        = string
}

variable "lambda_function_name" {
  description = "Lambda function name"
  type        = string
}

variable "lambda_handler" {
  description = "Handler name for Lambda function"
  type        = string
}

variable "lambda_runtime" {
  description = "Runtime for lambda function"
  type        = string
}

variable "s3_key" {
  description = "Name of the file in s3 where code is stored"
  type        = string
}

variable "Iam_role_name" {  
  description = "Name of the IAM Role"
  type        = string
}

variable "Iam_policy_name" {  
  description = "Name of the IAM policy"
  type        = string
}

variable "dynamodb_table_name" {       
  description = "Name of the DynamoDB Table"
  type        = string
}

variable "domain_name" {
  description = "Domain name for ACM Certificate"
  type        = string
}

variable "api_gateway_name" {
  description = "Name for API Gateway"
  type        = string 
}

variable "api_gateway_resource_path" {
  description = "Resource path within the API gateway"
  type = string
}