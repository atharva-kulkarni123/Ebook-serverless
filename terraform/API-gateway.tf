# API Gateway REST API
resource "aws_api_gateway_rest_api" "ebook_api" {
  name = var.api_gateway_name
  endpoint_configuration {
    types = ["REGIONAL"]
  }
}

# Resource
resource "aws_api_gateway_resource" "ebook_resource" {
  rest_api_id = aws_api_gateway_rest_api.ebook_api.id
  parent_id   = aws_api_gateway_rest_api.ebook_api.root_resource_id
  path_part   = var.api_gateway_resource_path
}

# Integration with Lambda
resource "aws_api_gateway_integration" "post_lambda" {
  rest_api_id             = aws_api_gateway_rest_api.ebook_api.id
  resource_id             = aws_api_gateway_resource.ebook_resource.id
  http_method             = aws_api_gateway_method.post_method.http_method
  integration_http_method = "POST"
  type                    = "AWS_PROXY"
  uri                     = aws_lambda_function.my_lambda.invoke_arn
}


resource "aws_api_gateway_integration" "options_integration" {
  rest_api_id = aws_api_gateway_rest_api.ebook_api.id
  resource_id = aws_api_gateway_resource.ebook_resource.id
  http_method = aws_api_gateway_method.options_method.http_method
  type        = "MOCK"

  request_templates = {
    "application/json" = "{\"statusCode\": 200}"
  }
}

# OPTIONS Method (CORS)
resource "aws_api_gateway_method" "options_method" {
  rest_api_id   = aws_api_gateway_rest_api.ebook_api.id
  resource_id   = aws_api_gateway_resource.ebook_resource.id
  http_method   = "OPTIONS"
  authorization = "NONE"
}

# POST Method (Lambda Proxy)
resource "aws_api_gateway_method" "post_method" {
  rest_api_id   = aws_api_gateway_rest_api.ebook_api.id
  resource_id   = aws_api_gateway_resource.ebook_resource.id
  http_method   = "POST"
  authorization = "NONE"
}

# Need to enable headers for CORS
resource "aws_api_gateway_method_response" "options_response" {
  rest_api_id = aws_api_gateway_rest_api.ebook_api.id
  resource_id = aws_api_gateway_resource.ebook_resource.id
  http_method = aws_api_gateway_method.options_method.http_method
  status_code = "200"

  response_parameters = {
    "method.response.header.Access-Control-Allow-Headers" = true
    "method.response.header.Access-Control-Allow-Methods" = true
    "method.response.header.Access-Control-Allow-Origin"  = true
  }
}

# Setting the enabled headers values for CORS
resource "aws_api_gateway_integration_response" "options_integration_response" {
  rest_api_id = aws_api_gateway_rest_api.ebook_api.id
  resource_id = aws_api_gateway_resource.ebook_resource.id
  http_method = aws_api_gateway_method.options_method.http_method
  status_code = aws_api_gateway_method_response.options_response.status_code

  response_parameters = {
    "method.response.header.Access-Control-Allow-Headers" = "'Content-Type,X-Amz-Date,Authorization,X-Api-Key,X-Amz-Security-Token'"
    "method.response.header.Access-Control-Allow-Methods" = "'OPTIONS,POST'"
    "method.response.header.Access-Control-Allow-Origin"  = "'*'"
  }

  response_templates = {
    "application/json" = "{}"
  }
}

# Deployment
resource "aws_api_gateway_deployment" "deployment" {
  rest_api_id = aws_api_gateway_rest_api.ebook_api.id
  depends_on = [
    aws_api_gateway_integration.post_lambda,
    aws_api_gateway_integration.options_integration,
    aws_api_gateway_integration_response.options_integration_response
  ]
}

# Stage
resource "aws_api_gateway_stage" "dev" {
  rest_api_id   = aws_api_gateway_rest_api.ebook_api.id
  deployment_id = aws_api_gateway_deployment.deployment.id
  stage_name    = "dev"
}

# Lambda Permission (API Gateway)
resource "aws_lambda_permission" "apigw_invoke" {
  statement_id  = "AllowAPIGatewayInvoke"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.my_lambda.function_name
  principal     = "apigateway.amazonaws.com"

  # Grant for the specific API & stage
  source_arn = "${aws_api_gateway_rest_api.ebook_api.execution_arn}/*/*"
}
