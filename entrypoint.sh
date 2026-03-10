#!/usr/bin/env bash

echo "Initializing the Airflow database..."
airflow db init

echo "Creating admin user..."
airflow users create \
    --username admin \
    --firstname Tillmann \
    --lastname Stralka \
    --role Admin \
    --email TStralka@heringer-consulting.de \
    --password admin

echo "Starting $1..."
exec airflow "$1"
