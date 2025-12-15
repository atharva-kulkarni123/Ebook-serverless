resource "aws_ses_email_identity" "receiver" {
  email = var.receiver_mail
}

resource "aws_ses_email_identity" "mailer" {
  email = var.sender_mail
}