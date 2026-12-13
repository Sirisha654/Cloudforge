import os
from fastapi import FastAPI, HTTPException
from fastapi.responses import Response
from prometheus_client import Counter, generate_latest

app = FastAPI(title="CloudForge Checkout API")

checkout_counter = Counter(
    "cloudforge_checkout_total",
    "Number of checkout requests",
    ["status"]
)

@app.get("/")
def home():
    return {"project": "CloudForge", "status": "running"}

@app.get("/healthz")
def health():
    return {"status": "healthy"}

@app.get("/readyz")
def ready():
    return {"status": "ready"}

@app.get("/checkout")
def checkout():
    if os.getenv("SIMULATE_FAILURE", "false") == "true":
        checkout_counter.labels(status="failed").inc()
        raise HTTPException(500, "Simulated payment failure")

    checkout_counter.labels(status="success").inc()
    return {"order_id": "ORD-1001", "status": "success"}

@app.get("/metrics")
def metrics():
    return Response(
        generate_latest(),
        media_type="text/plain; version=0.0.4"
    )
