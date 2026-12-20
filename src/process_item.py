import boto3
import json
import os

s3 = boto3.client("s3")

bucket_name = os.environ["BUCKET_NAME"]


def lambda_handler(event, context):
    for record in event["Records"]:
        message = json.loads(record["body"])
        item = message["detail"]

        print(f"Processing item: {item['item_id']}")

        if item.get("force_fail") is True:
            raise RuntimeError("Simulated processing failure")

        s3.put_object(
            Bucket=bucket_name,
            Key=f"processed/{item['item_id']}.json",
            Body=json.dumps(message),
            ContentType="application/json"
        )

        print("Item processed successfully")