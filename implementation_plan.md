# Implementation Plan - second-project

This plan outlines the Terraform configuration and Lambda code to be created for `second-project`.

## User Review Required
> [!IMPORTANT]
> The S3 bucket (`my-terraform-status`) and DynamoDB table (`terraform-lock`) must be created manually before applying this configuration, as per the `manual_steps.md` guide.

## Proposed Changes

### `second-project` Directory

#### [NEW] [greeting.py](file:///c:/repos/AI/Terraform/second-project/greeting.py)
Python script for the Lambda function.
- Calculates days until New Year.
- Formats message: "Happy New Year! X days to countdown".
- Publishes to SNS topic (ARN passed via environment variable).

#### [NEW] [providers.tf](file:///c:/repos/AI/Terraform/second-project/providers.tf)
- Configures `aws` provider.
- Configures `backend "s3"` block (using placeholders for user to verify).

#### [NEW] [variables.tf](file:///c:/repos/AI/Terraform/second-project/variables.tf)
- `aws_region`: Default to `us-east-1` (or user preference).
- `sns_email`: Email address for subscription.

#### [NEW] [lambda.tf](file:///c:/repos/AI/Terraform/second-project/lambda.tf)
- `aws_iam_role`: Execution role for Lambda.
- `aws_iam_policy`: Allow Logging and SNS Publish.
- `data "archive_file"`: Zip the python code.
- `aws_lambda_function`: The function itself, environment variable for SNS ARN.

#### [NEW] [sns.tf](file:///c:/repos/AI/Terraform/second-project/sns.tf)
- `aws_sns_topic`: Topic for greetings.
- `aws_sns_topic_subscription`: Email subscription.

#### [NEW] [eventbridge.tf](file:///c:/repos/AI/Terraform/second-project/eventbridge.tf)
- `aws_cloudwatch_event_rule`: Schedule expression `cron(0 0 * * ? *)` (Daily at midnight).
- `aws_cloudwatch_event_target`: Triggers Lambda.
- `aws_lambda_permission`: Allow EventBridge to invoke Lambda.

#### [NEW] [dashboard.tf](file:///c:/repos/AI/Terraform/second-project/dashboard.tf)
- `aws_cloudwatch_dashboard`: Creates a dashboard named `NewYearGreetingDashboard`.
- **Widgets**:
    - **Invocations**: Lambda invocation count.
    - **Errors**: Lambda error count.
    - **Duration**: Average and Max execution time.
    - **SNS Delivery**: Success/Failure metrics.

## Verification Plan

### Automated Tests
- Run `terraform validate` to ensure syntax correctness.
- Run `terraform fmt` to ensure style.

### Manual Verification
1.  **Init**: Run `terraform init` (requires manual backend setup first).
2.  **Plan**: Run `terraform plan` to see resources.
3.  **Apply (Optional)**: If user wants to deploy, run `terraform apply`.
4.  **Functional Test**: 
    - Trigger Lambda manually via Console or CLI: `aws lambda invoke ...`
    - Check EventBridge schedule (wait or force run).
    - Check email inbox for greeting.
