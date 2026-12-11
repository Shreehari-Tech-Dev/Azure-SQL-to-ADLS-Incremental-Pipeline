# Environment Setup

## Project Overview

This document describes the development environment and prerequisites required to implement the Azure SQL to ADLS Gen2 Incremental Data Ingestion Pipeline.

## Development Environment

| Component | Technology |
|---|---|
| Operating System | Windows |
| Source Database | Microsoft SQL Server |
| Database Management | SQL Server Management Studio |
| Cloud Platform | Microsoft Azure |
| Data Orchestration | Azure Data Factory |
| Cloud Storage | Azure Data Lake Storage Gen2 |
| Integration Runtime | Self-Hosted Integration Runtime |
| Processing Language | SQL |

## Project Database

Database Name: `RetailOperationsDB`

The database simulates a retail operational system containing customer, product, and transaction information.

## Prerequisites

- Microsoft Azure subscription.
- SQL Server installation.
- SQL Server Management Studio.
- Azure Data Factory.
- Azure Storage Account with Hierarchical Namespace enabled.
- Self-Hosted Integration Runtime.

## Implementation Scope

The project demonstrates:

- Full data ingestion.
- Incremental data ingestion.
- Watermark-based extraction.
- Cloud storage integration.
- Pipeline orchestration.
- Data validation.
- Error handling and monitoring.

## Environment Strategy

The project uses a development environment to implement and validate the data ingestion framework before considering production-oriented deployment.
