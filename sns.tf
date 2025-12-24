resource "aws_sns_topic" "greeting_topic" {
  name = "daily-greeting-topic"
}

resource "aws_sns_topic_subscription" "email_subscription" {
  topic_arn = aws_sns_topic.greeting_topic.arn
  protocol  = "email"
  endpoint  = var.sns_email
}
