from fastapi import FastAPI
from fastapi.responses import FileResponse
from fastapi.staticfiles import StaticFiles
import datetime
import os

app = FastAPI(title="ArcticNet Research API")

BASE_DIR = os.path.dirname(os.path.abspath(__file__))

@app.get("/")
def root():
    return {"message": "ArcticNet Platform Running", "project": "ArcticNet"}

@app.get("/health")
def health():
    return {"status": "healthy", "timestamp": str(datetime.datetime.now())}

@app.get("/ready")
def ready():
    return {"status": "ready"}

@app.get("/sensors")
def sensors():
    return {
        "active_sensors": 1247,
        "buoys_online": 89,
        "weather_stations": 342,
        "last_sync": str(datetime.datetime.now())
    }

@app.get("/dashboard")
def dashboard():
    return FileResponse(os.path.join(BASE_DIR, "dashboard", "index.html"))
