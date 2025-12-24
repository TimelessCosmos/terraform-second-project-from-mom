data "aws_iam_policy_document" "lambda_assume_role" {
  statement {
    effect = "Allow"

    principals {
      type        = "Service"
      identifiers = ["lambda.amazonaws.com"]
    }

    actions = ["sts:AssumeRole"]
  }
}

resource "aws_iam_role" "lambda_exec_role" {
  name               = "greeting_lambda_exec_role"
  assume_role_policy = data.aws_iam_policy_document.lambda_assume_role.json
}

# Policy for Logging and SNS Publish
data "aws_iam_policy_document" "lambda_policy_doc" {
  statement {
    effect = "Allow"
    actions = [
      "logs:CreateLogGroup",
      "logs:CreateLogStream",
      "logs:PutLogEvents"
    ]
    resources = ["arn:aws:logs:*:*:*"]
  }

  statement {
    effect    = "Allow"
    actions   = ["sns:Publish"]
    resources = [aws_sns_topic.greeting_topic.arn]
  }
}

resource "aws_iam_policy" "lambda_policy" {
  name        = "greeting_lambda_policy"
  description = "IAM policy for greeting lambda function"
  policy      = data.aws_iam_policy_document.lambda_policy_doc.json
}

resource "aws_iam_role_policy_attachment" "lambda_logs" {
  role       = aws_iam_role.lambda_exec_role.name
  policy_arn = aws_iam_policy.lambda_policy.arn
}

data "archive_file" "greeting_zip" {
  type        = "zip"
  source_file = "${path.module}/greeting.py"
  output_path = "${path.module}/greeting.zip"
}

resource "aws_lambda_function" "greeting_function" {
  filename         = data.archive_file.greeting_zip.output_path
  function_name    = "daily_new_year_greeting"
  role             = aws_iam_role.lambda_exec_role.arn
  handler          = "greeting.lambda_handler"
  source_code_hash = data.archive_file.greeting_zip.output_base64sha256
  runtime          = "python3.9"

  environment {
    variables = {
      SNS_TOPIC_ARN = aws_sns_topic.greeting_topic.arn
    }
  }
}
