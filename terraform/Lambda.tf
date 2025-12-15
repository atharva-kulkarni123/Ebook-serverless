resource "aws_lambda_function" "my_lambda" {
  function_name = var.lambda_function_name
  role          = aws_iam_role.custom_role.arn
  handler       = var.lambda_handler
  runtime       = var.lambda_runtime

  s3_bucket = aws_s3_bucket.Ebook_bucket.id
  s3_key    = var.s3_key

  source_code_hash = filebase64sha256(var.s3_key)
}