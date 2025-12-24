# Walkthrough - second-project

This guide explains the Terraform project created for the Daily New Year Greeting system and how to deploy it.

## Changes Made

### Files Created
- **[greeting.py](file:///c:/repos/AI/Terraform/second-project/greeting.py)**: Python Lambda function that calculates days until New Year and publishes to SNS.
- **[providers.tf](file:///c:/repos/AI/Terraform/second-project/providers.tf)**: Configures AWS provider and the S3 backend (using `my-terraform-status-zheng`).
- **[variables.tf](file:///c:/repos/AI/Terraform/second-project/variables.tf)**: Defines `aws_region` and `sns_email`.
- **[lambda.tf](file:///c:/repos/AI/Terraform/second-project/lambda.tf)**: Sets up the Lambda function, IAM execution role, and ZIP archiving.
- **[sns.tf](file:///c:/repos/AI/Terraform/second-project/sns.tf)**: Creates the SNS Topic and Email Subscription.
- **[eventbridge.tf](file:///c:/repos/AI/Terraform/second-project/eventbridge.tf)**: Configures the scheduled trigger (daily at midnight).
- **[dashboard.tf](file:///c:/repos/AI/Terraform/second-project/dashboard.tf)**: Creates a CloudWatch Dashboard `NewYearGreetingDashboard` to monitor Lambda and SNS metrics.

## Verification Results

### Automated Checks
- `terraform fmt`: Ran successfully, code is properly formatted.
- `terraform validate`: Pending user execution (requires AWS auth).

## Deployment Instructions

1.  **Navigate to Directory**:
    ```powershell
    cd c:\repos\AI\Terraform\second-project
    ```

2.  **Initialize Terraform**:
    This will configure the backend and download providers.
    ```powershell
    terraform init
    ```

3.  **Plan Deployment**:
    Review the resources that will be created.
    ```powershell
    terraform plan
    ```

4.  **Deploy**:
    Apply the configuration. You will be prompted for the `sns_email` if not provided via `-var`.
    ```powershell
    terraform apply -var="sns_email=your-email@example.com"
    ```

5.  **Confirm Subscription**:
    Check your email inbox for a confirmation message from AWS SNS and click the link to confirm the subscription.

## Manual Testing
After deployment, you can test the function immediately:
- Go to the **AWS Lambda Console**.
- Find the function `daily_new_year_greeting`.
- Click **Test** -> **Create new event** (default JSON is fine) -> **Test**.
- Check your email for the greeting.

## Clean Up

When you are finished with the project, you can remove all the resources created by Terraform to avoid unnecessary AWS charges.

1.  **Destroy Resources**:
    ```powershell
    terraform destroy -var="sns_email=your-email@example.com"
    ```
    Type `yes` when prompted to confirm.

2.  **Manual Cleanup** (Optional):
    - The S3 bucket (`my-terraform-status-zheng`) and DynamoDB table (`terraform-lock`) were created manually. Terraform will **not** destroy these. You must delete them manually via the AWS Console if you no longer need them.
