# Azure Infrastructure Setup

## Overview

The project uses Microsoft Azure as the cloud infrastructure for data ingestion and storage.

## Resource Configuration

| Resource | Name |
|---|---|
| Resource Group | rg-retail-de-ingestion-dev |
| Storage Account | stretaildeingestdev01 |
| Data Factory | adf-retail-ingestion-dev-01 |
| Storage Type | ADLS Gen2 |
| Redundancy | LRS |
| Performance | Standard |

## ADLS Gen2 Configuration

Hierarchical Namespace: Enabled.

## Storage Containers

| Container | Responsibility |
|---|---|
| raw | Stores extracted source data |
| processed | Stores successfully processed data |
| archive | Maintains archived data |
| logs | Stores ingestion-related logs |

## Storage Architecture

```text
ADLS Gen2
│
├── raw/
│   ├── Customers/
│   ├── Products/
│   ├── Orders/
│   └── OrderDetails/
│
├── processed/
├── archive/
└── logs/
```

The source data will be organized by table and ingestion batch.
