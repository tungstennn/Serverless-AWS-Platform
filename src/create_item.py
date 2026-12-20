import boto3
import json
import os
import uuid

from datetime import datetime, timezone

dynamodb = boto3.resource("dynamodb")
eventbridge = boto3.client("events")

table = dynamodb.Table(os.environ["TABLE_NAME"])
event_bus = os.environ["EVENT_BUS_NAME"]


def lambda_handler(event, context):
    try:
        body = json.loads(event.get("body") or "{}")
    except (ValueError, TypeError):
        return {
            "statusCode": 400,
            "body": json.dumps({"message": "Invalid JSON"})
        }

    if not isinstance(body, dict) or not body.get("name") or not body.get("category"):
        return {
            "statusCode": 400,
            "body": json.dumps({"message": "Name and category are required"})
        }

    now = datetime.now(timezone.utc)

    item = {
        "item_id": str(uuid.uuid4()),
        "name": body["name"],
        "category": body["category"],
        "created_at": now.isoformat(),
        "expires_at": int(now.timestamp()) + (7 * 24 * 60 * 60)
    }

    table.put_item(Item=item)

    result = eventbridge.put_events(
        Entries=[
            {
                "Source": "serverless-platform",
                "DetailType": "item.created",
                "Detail": json.dumps(item),
                "EventBusName": event_bus
            }
        ]
    )

    if result["FailedEntryCount"] > 0:
        print(result)
        return {
            "statusCode": 502,
            "body": json.dumps({"message": "Item saved but event publishing failed"})
        }

    return {
        "statusCode": 201,
        "body": json.dumps(item)
    }