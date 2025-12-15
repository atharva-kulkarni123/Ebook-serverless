resource "aws_iam_policy" "custom_policy" {
  name        = var.Iam_policy_name
  description = "Custom policy for Lambda function to write logs to CloudWatch and send emails via SES"

  policy = jsonencode({
    "Version": "2012-10-17",
    "Statement": [
        {
        "Sid": "CloudWatchLogsBasic",
        "Effect": "Allow",
        "Action": ["logs:CreateLogGroup"],
        "Resource": "*"
        },
        {
        "Sid": "CloudWatchLogsStreamEvents",
        "Effect": "Allow",
        "Action": ["logs:CreateLogStream","logs:PutLogEvents"],
        "Resource": "*"
        },
        {
        "Sid": "AllowSesSendEmail",
        "Effect": "Allow",
        "Action": ["ses:SendEmail","ses:SendRawEmail"],
        "Resource": "*"
        },
        { 
          "Sid": "AllowDynamoDBPutItem",
          "Effect": "Allow", 
          "Action": ["dynamodb:PutItem"], 
          "Resource": "*" 
        }
    ]})
}

resource "aws_iam_role" "custom_role" {
  name = var.Iam_role_name

  # Trust policy allowing EC2 instances to assume this role
  assume_role_policy = jsonencode({
    Version = "2012-10-17",
    Statement = [
      {
        Action = "sts:AssumeRole",
        Effect = "Allow",
        Principal = {
          Service = "lambda.amazonaws.com"
        }
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "s3_read_attachment" {
  role       = aws_iam_role.custom_role.name
  policy_arn = aws_iam_policy.custom_policy.arn
}