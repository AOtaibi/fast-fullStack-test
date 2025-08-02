#!/bin/bash

# Run the pre-start script
python pre_start.py

# Start the main application
uvicorn main:app --host 0.0.0.0 --port 8000
