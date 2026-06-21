#!/usr/bin/env bash
set -e

echo "Running Database Setup..."
python main.py setup

echo "Starting Uvicorn Server..."
uvicorn api.app:app --host 0.0.0.0 --port ${PORT:-10000}
