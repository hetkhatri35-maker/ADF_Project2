# Delivery & Logistics Analytics
# 🚚 Delivery & Logistics Analytics — End-to-End Data Engineering & BI Project

## 📌 Project Overview

This project demonstrates an end-to-end data analytics pipeline built to analyze shipment operations, delivery performance, driver workloads, hub operations, and delivery scan activities.

The project integrates data cleaning using Python, cloud storage using Azure Blob Storage, automated data pipelines using Azure Data Factory, data transformation and warehouse development using SQL, and interactive dashboards using Power BI.

---

## 🏗️ Project Architecture

CSV Source Files → Python Data Cleaning → Azure Blob Storage → Azure Data Factory → Azure SQL Database → SQL Data Warehouse → Power BI Dashboard

---

## 🛠️ Tools & Technologies

- **Python** – Data cleaning and preprocessing
- **Pandas** – Data manipulation
- **Azure Blob Storage** – Cloud data storage
- **Azure Data Factory (ADF)** – Data ingestion and pipeline orchestration
- **Azure SQL Database** – Data staging and warehouse storage
- **SQL Server Management Studio (SSMS)** – SQL development and analysis
- **Power BI** – Interactive data visualization and business intelligence
- **DAX** – KPI calculations and analytical measures
- **GitHub** – Project documentation and version control

---

## 📂 Project Structure

- `Python/` – Python data cleaning notebook
- `Dataset/` – Cleaned datasets used in the project
- `SQL/` – SQL table creation scripts and analytical queries
- `PowerBI/` – Power BI dashboard file
- `dataset/` – Azure Data Factory dataset configurations
- `factory/` – Azure Data Factory factory configuration
- `linkedService/` – Azure Data Factory linked service configurations
- `pipeline/` – Azure Data Factory pipeline definitions

---

## 🔄 Project Workflow

### 1. Data Cleaning — Python

- Loaded the source CSV datasets using Pandas.
- Checked and cleaned the data.
- Prepared structured datasets for cloud ingestion.
- Exported cleaned datasets for further processing.

### 2. Cloud Storage — Azure Blob Storage

- Created an Azure Storage Account.
- Created `raw` and `cleaned` containers.
- Stored source and processed datasets in cloud storage.

### 3. Data Pipeline — Azure Data Factory

- Created linked services for Azure Blob Storage and Azure SQL Database.
- Created datasets for source and destination data.
- Developed pipelines to automate data loading.
- Loaded datasets into SQL staging tables.

### 4. SQL Database & Data Warehouse

- Created staging tables to store incoming data.
- Developed dimension tables:
  - DimDate
  - DimDriver
  - DimHub
- Developed fact tables:
  - FactShipments
  - FactDeliveryScans
- Established primary keys and foreign key relationships.
- Built a dimensional data model for analytical reporting.

### 5. SQL Data Analysis

Performed analysis using SQL queries to explore:

- Total shipments
- Delivered and undelivered shipments
- Delivery rate
- Delivery scan activities
- Driver workload
- Hub performance
- Shipment status distribution
- On-time and late deliveries

### 6. Power BI Dashboard

Created a two-page interactive dashboard.

**Page 1 — Logistics Overview**
- Total shipments
- Delivered shipments
- Delivery rate
- On-time deliveries
- Late deliveries
- Shipment trends
- Origin and destination hub analysis
- Delivery status distribution

**Page 2 — Operational Performance**
- Driver workload
- Hub workload
- Vehicle type distribution
- Scan activity analysis
- Operational performance indicators

---

## 📊 Key Project Metrics

| Metric | Value |
|---|---:|
| Total Shipments | 50 |
| Delivered Shipments | 22 |
| Delivery Rate | 44% |
| Undelivered Shipments | 28 |
| Drivers | 15 |
| Hubs | 5 |
| Delivery Scan Events | 154 |
| Average Scans per Shipment | 3.08 |
| Late Deliveries | 0 |

---

## 🎯 Project Objectives

- Build an end-to-end cloud data pipeline.
- Automate data ingestion using Azure Data Factory.
- Develop a dimensional data warehouse using SQL.
- Analyze logistics and delivery operations.
- Create business-oriented KPIs and dashboards.
- Practice real-world data engineering and analytics workflows.

---

## 📈 Business Insights

- Analyzed shipment completion and delivery performance.
- Evaluated workload distribution among drivers.
- Compared shipment volumes across hubs.
- Examined delivery scan activities and shipment progress.
- Built KPIs to monitor logistics operations.

---

## 👨‍💻 Author

**Het Khatri**  
Computer Engineering | Data Analytics & Business Intelligence

# 🚚 Delivery & Logistics Analytics — End-to-End Data Engineering & BI Project

## 📌 Project Overview

This project demonstrates an end-to-end data analytics pipeline built to analyze shipment operations, delivery performance, driver workloads, hub operations, and delivery scan activities.

The project integrates data cleaning using Python, cloud storage using Azure Blob Storage, automated data pipelines using Azure Data Factory, data transformation and warehouse development using SQL, and interactive dashboards using Power BI.

---

## 🏗️ Project Architecture

CSV Source Files → Python Data Cleaning → Azure Blob Storage → Azure Data Factory → Azure SQL Database → SQL Data Warehouse → Power BI Dashboard

---

## 🛠️ Tools & Technologies

- **Python** – Data cleaning and preprocessing
- **Pandas** – Data manipulation
- **Azure Blob Storage** – Cloud data storage
- **Azure Data Factory (ADF)** – Data ingestion and pipeline orchestration
- **Azure SQL Database** – Data staging and warehouse storage
- **SQL Server Management Studio (SSMS)** – SQL development and analysis
- **Power BI** – Interactive data visualization and business intelligence
- **DAX** – KPI calculations and analytical measures
- **GitHub** – Project documentation and version control

---

## 📂 Project Structure

- `Python/` – Python data cleaning notebook
- `Dataset/` – Cleaned datasets used in the project
- `SQL/` – SQL table creation scripts and analytical queries
- `PowerBI/` – Power BI dashboard file
- `dataset/` – Azure Data Factory dataset configurations
- `factory/` – Azure Data Factory factory configuration
- `linkedService/` – Azure Data Factory linked service configurations
- `pipeline/` – Azure Data Factory pipeline definitions

---

## 🔄 Project Workflow

### 1. Data Cleaning — Python

- Loaded the source CSV datasets using Pandas.
- Checked and cleaned the data.
- Prepared structured datasets for cloud ingestion.
- Exported cleaned datasets for further processing.

### 2. Cloud Storage — Azure Blob Storage

- Created an Azure Storage Account.
- Created `raw` and `cleaned` containers.
- Stored source and processed datasets in cloud storage.

### 3. Data Pipeline — Azure Data Factory

- Created linked services for Azure Blob Storage and Azure SQL Database.
- Created datasets for source and destination data.
- Developed pipelines to automate data loading.
- Loaded datasets into SQL staging tables.

### 4. SQL Database & Data Warehouse

- Created staging tables to store incoming data.
- Developed dimension tables:
  - DimDate
  - DimDriver
  - DimHub
- Developed fact tables:
  - FactShipments
  - FactDeliveryScans
- Established primary keys and foreign key relationships.
- Built a dimensional data model for analytical reporting.

### 5. SQL Data Analysis

Performed analysis using SQL queries to explore:

- Total shipments
- Delivered and undelivered shipments
- Delivery rate
- Delivery scan activities
- Driver workload
- Hub performance
- Shipment status distribution
- On-time and late deliveries

### 6. Power BI Dashboard

Created a two-page interactive dashboard.

**Page 1 — Logistics Overview**
- Total shipments
- Delivered shipments
- Delivery rate
- On-time deliveries
- Late deliveries
- Shipment trends
- Origin and destination hub analysis
- Delivery status distribution

**Page 2 — Operational Performance**
- Driver workload
- Hub workload
- Vehicle type distribution
- Scan activity analysis
- Operational performance indicators

---

## 📊 Key Project Metrics

| Metric | Value |
|---|---:|
| Total Shipments | 50 |
| Delivered Shipments | 22 |
| Delivery Rate | 44% |
| Undelivered Shipments | 28 |
| Drivers | 15 |
| Hubs | 5 |
| Delivery Scan Events | 154 |
| Average Scans per Shipment | 3.08 |
| Late Deliveries | 0 |

---

## 🎯 Project Objectives

- Build an end-to-end cloud data pipeline.
- Automate data ingestion using Azure Data Factory.
- Develop a dimensional data warehouse using SQL.
- Analyze logistics and delivery operations.
- Create business-oriented KPIs and dashboards.
- Practice real-world data engineering and analytics workflows.

---

## 📈 Business Insights

- Analyzed shipment completion and delivery performance.
- Evaluated workload distribution among drivers.
- Compared shipment volumes across hubs.
- Examined delivery scan activities and shipment progress.
- Built KPIs to monitor logistics operations.

---

## 👨‍💻 Author

**Het Khatri**  
Computer Engineering | Data Analytics & Business Intelligence



