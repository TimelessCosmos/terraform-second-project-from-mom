resource "aws_cloudwatch_dashboard" "year_countdown_dashboard" {
  dashboard_name = "NewYearGreetingDashboard"

  dashboard_body = jsonencode({
    widgets = [
      {
        type   = "metric"
        x      = 0
        y      = 0
        width  = 12
        height = 6
        properties = {
          metrics = [
            ["AWS/Lambda", "Invocations", "FunctionName", aws_lambda_function.greeting_function.function_name],
            [".", "Errors", ".", "."]
          ]
          view    = "timeSeries"
          stacked = false
          region  = var.aws_region
          title   = "Lambda Invocations & Errors"
        }
      },
      {
        type   = "metric"
        x      = 12
        y      = 0
        width  = 12
        height = 6
        properties = {
          metrics = [
            ["AWS/Lambda", "Duration", "FunctionName", aws_lambda_function.greeting_function.function_name, { "stat" : "Average" }],
            ["...", { "stat" : "Maximum" }]
          ]
          view   = "timeSeries"
          region = var.aws_region
          title  = "Lambda Duration (ms)"
        }
      },
      {
        type   = "metric"
        x      = 0
        y      = 6
        width  = 24
        height = 6
        properties = {
          metrics = [
            ["AWS/SNS", "NumberOfMessagesPublished", "TopicName", aws_sns_topic.greeting_topic.name],
            [".", "NumberOfNotificationsFailed", ".", "."]
          ]
          view   = "timeSeries"
          region = var.aws_region
          title  = "SNS Delivery Status"
        }
      }
    ]
  })
}
