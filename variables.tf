variable "aws_region" {
  description = "AWS region for all resources."
  type        = string
  default     = "us-east-1"
}

variable "sns_email" {
  description = "Email address to subscribe to the SNS topic for greetings."
  type        = string
  default     = "example@example.com" # User should override this
}
