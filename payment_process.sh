#!/bin/bash

# Define the file we are looking for
DATA_FILE="payment_data.csv"

echo "Starting Post-Processing Health Check..."

# Check if the file exists
if [ -f "$DATA_FILE" ]; then
    echo "SUCCESS: $DATA_FILE found. Proceeding with processing..."
else
    echo "ERROR: $DATA_FILE is missing! Alerting team..."
    exit 1
fi
