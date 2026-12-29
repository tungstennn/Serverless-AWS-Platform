import json
import os
import runpy
import sys
import unittest

from pathlib import Path
from unittest.mock import Mock, patch

SRC = Path(__file__).resolve().parents[1] / "src"


# Load a Lambda using fake AWS services and environment variables
def load_handler(name, aws, environment):
    with patch.dict(sys.modules, {"boto3": aws}):
        with patch.dict(os.environ, environment):
            module = runpy.run_path(str(SRC / f"{name}.py"))

    return module["lambda_handler"]


class CreateItemTests(unittest.TestCase):

    def setUp(self):
        self.table = Mock()
        self.events = Mock()

        aws = Mock()
        aws.resource.return_value.Table.return_value = self.table
        aws.client.return_value = self.events

        environment = {
            "TABLE_NAME": "items",
            "EVENT_BUS_NAME": "test-bus"
        }

        self.handler = load_handler("create_item", aws, environment)

    def test_invalid_input(self):
        # Arrange
        invalid_bodies = [
            "{",
            json.dumps({"name": "hammer"}),
            json.dumps({"category": "tools"})
        ]

        for body in invalid_bodies:
            # Act
            response = self.handler({"body": body}, None)

            # Assert
            self.assertEqual(response["statusCode"], 400)
            self.table.put_item.assert_not_called()
            self.events.put_events.assert_not_called()

    def test_create_item(self):
        # Arrange
        item = {"name": "hammer", "category": "tools"}
        event = {"body": json.dumps(item)}

        self.events.put_events.return_value = {
            "FailedEntryCount": 0
        }

        # Act
        response = self.handler(event, None)

        # Assert
        self.assertEqual(response["statusCode"], 201)

        saved_item = json.loads(response["body"])

        self.assertEqual(saved_item["name"], "hammer")
        self.assertEqual(saved_item["category"], "tools")
        self.assertTrue(saved_item["item_id"])

        # Check DynamoDB received the item
        self.table.put_item.assert_called_once_with(Item=saved_item)

        # Check EventBridge received the item
        self.events.put_events.assert_called_once()

        entries = self.events.put_events.call_args.kwargs["Entries"]

        self.assertEqual(len(entries), 1)

        entry = entries[0]

        self.assertEqual(entry["EventBusName"], "test-bus")
        self.assertEqual(entry["Source"], "serverless-platform")
        self.assertEqual(entry["DetailType"], "item.created")
        self.assertEqual(json.loads(entry["Detail"]), saved_item)


class ProcessItemTests(unittest.TestCase):

    def setUp(self):
        self.s3 = Mock()

        aws = Mock()
        aws.client.return_value = self.s3

        environment = {"BUCKET_NAME": "test-bucket"}

        self.handler = load_handler("process_item", aws, environment)

    def test_process_item(self):
        # Arrange
        body = json.dumps({"detail": {"item_id": "123"}})
        event = {"Records": [{"body": body}]}

        # Act
        self.handler(event, None)

        # Assert
        self.s3.put_object.assert_called_once_with(
            Bucket="test-bucket",
            Key="processed/123.json",
            Body=body,
            ContentType="application/json"
        )

    def test_failed_item(self):
        # Arrange
        item = {"item_id": "123", "force_fail": True}
        body = json.dumps({"detail": item})
        event = {"Records": [{"body": body}]}

        # Act and Assert
        with self.assertRaisesRegex(RuntimeError, "Simulated processing failure"):
            self.handler(event, None)

        self.s3.put_object.assert_not_called()