import os
import boto3
import datetime
import json

def lambda_handler(event, context):
    # Get today's date
    today = datetime.date.today()
    current_year = today.year
    
    # Calculate next New Year's Day
    new_year = datetime.date(current_year + 1, 1, 1)
    
    # If today is New Year's Day (unlikely given the logic below, but good to handle)
    if today.month == 1 and today.day == 1:
        new_year = datetime.date(current_year, 1, 1)
    
    delta = new_year - today
    days_left = delta.days

    # Format the message
    # Requirement: "Happy New Year! X days to countdown"
    message = f"Happy New Year! {days_left} days to countdown"
    
    print(f"Message generated: {message}")

    # Publish to SNS
    sns_topic_arn = os.environ.get('SNS_TOPIC_ARN')
    if sns_topic_arn:
        sns = boto3.client('sns')
        try:
            response = sns.publish(
                TopicArn=sns_topic_arn,
                Message=message,
                Subject="Daily New Year Countdown"
            )
            print(f"Message published to SNS: {response.get('MessageId')}")
        except Exception as e:
            print(f"Error publishing to SNS: {str(e)}")
            raise e
    else:
        print("SNS_TOPIC_ARN environment variable not set.")
    
    return {
        'statusCode': 200,
        'body': json.dumps('Greeting sent successfully!')
    }
