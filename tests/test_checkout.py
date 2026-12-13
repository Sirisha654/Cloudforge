import os
import sys

sys.path.insert(0, os.path.abspath("apps/checkout-api"))

from fastapi.testclient import TestClient
from main import app

client = TestClient(app)

def test_health():
    assert client.get("/healthz").status_code == 200

def test_checkout_success(monkeypatch):
    monkeypatch.delenv("SIMULATE_FAILURE", raising=False)
    assert client.get("/checkout").status_code == 200

def test_checkout_failure(monkeypatch):
    monkeypatch.setenv("SIMULATE_FAILURE", "true")
    assert client.get("/checkout").status_code == 500

def test_metrics():
    assert client.get("/metrics").status_code == 200
