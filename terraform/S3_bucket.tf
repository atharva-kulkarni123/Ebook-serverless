# Need to add block for adding files to the bucket.

resource "aws_s3_bucket" "Ebook_bucket" {
  bucket = var.s3_bucket_name
}

resource "aws_s3_bucket_versioning" "Ebook_bucket_versioning" {
  bucket = aws_s3_bucket.Ebook_bucket.id
  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_public_access_block" "Ebook_bucket_public_access" {
  bucket = aws_s3_bucket.Ebook_bucket.id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

resource "aws_s3_bucket_policy" "inline_policy" {
  depends_on = [aws_s3_bucket_public_access_block.Ebook_bucket_public_access]
  bucket     = aws_s3_bucket.Ebook_bucket.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid       = "PublicReadGetObject"
        Effect    = "Allow"
        Principal = "*"
        Action    = "s3:GetObject"
        Resource  = "${aws_s3_bucket.Ebook_bucket.arn}/*"
      }
    ]
  })
}


resource "aws_s3_bucket_website_configuration" "example" {
  bucket = aws_s3_bucket.Ebook_bucket.id

  index_document {
    suffix = "index.html"
  }

  error_document {
    key = "404.html"
  }
}