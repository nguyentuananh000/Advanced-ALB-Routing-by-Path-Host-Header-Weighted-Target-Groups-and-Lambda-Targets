import json

def lambda_handler(event, context):
    path = event.get("path", "/")
    query = event.get("queryStringParameters") or {}

    payload = {
        "app": "lambda-service",
        "backend_type": "AWS Lambda",
        "version": "1.0",
        "path": path,
        "query": query
    }

    return {
        "statusCode": 200,
        "statusDescription": "200 OK",
        "isBase64Encoded": False,
        "headers": {
            "Content-Type": "application/json"
        },
        "body": json.dumps(payload)
    }