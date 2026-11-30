# Delivery & Logistics Analytics Dataset

This folder contains the datasets used in the Delivery & Logistics Analytics project.

## Source Files

- shipments.csv – Shipment records and delivery information
- delivery_scans.csv – Shipment tracking and scan events
- drivers.csv – Driver details
- hubs.csv – Hub information

## Data Processing

The original CSV files were processed and cleaned using Python
in Google Colab before being uploaded to Azure Blob Storage.

The cleaned datasets were then ingested into Azure SQL Database
using Azure Data Factory.

## Dataset Size

- Shipments: 50 rows
- Delivery Scans: 154 rows
- Drivers: 15 rows
- Hubs: 5 rows
