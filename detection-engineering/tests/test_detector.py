from detector import detect, lambda_handler, summarize

def test_detector_rules():
    events = [
        {"eventId": "example-1", "eventName": "ConsoleLogin", "success": False},
        {"eventId": "example-2", "eventName": "GetCallerIdentity", "errorCode": "AccessDenied"},
        {"eventId": "example-3", "eventName": "OperatorCall", "outcome": "denied"},
        {"eventId": "example-4", "source": "workers", "status": 502},
        {"eventId": "example-5", "eventName": "ScheduledJob", "status": "failed"},
    ]
    findings = detect(events)
    assert len(findings) == 5
    assert summarize(findings)["auth_failure"] == 1

def test_lambda_dry_run():
    response = lambda_handler({"Records": [{"detail": {"eventName": "OperatorCall", "outcome": "denied"}}]}, None)
    assert response["mode"] == "DRY_RUN"
    assert response["finding_count"] == 1
