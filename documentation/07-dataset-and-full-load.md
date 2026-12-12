# Dataset Configuration and Initial Full Load

## Overview

This implementation establishes source and destination datasets in Azure Data Factory and implements the initial full data ingestion from SQL Server into Azure Data Lake Storage Gen2.

## Source Configuration

Source System: SQL Server

Database: RetailOperationsDB

Source Table: Customers

## Destination Configuration

Storage: Azure Data Lake Storage Gen2

Container: raw

Directory: Customers

File Format: Parquet

## Pipeline Configuration

Pipeline: pl_full_load_customers

Activity: cpy_full_load_customers

Activity Type: Copy Data

## Data Flow

SQL Server → Azure Data Factory → ADLS Gen2

## Full Load Strategy

The initial execution extracts all available records from the Customers source table.

The extracted records are written into ADLS Gen2 in Parquet format.

## Validation Strategy

The implementation is validated using:

- Source record count.
- Destination record count.
- Pipeline execution status.
- Destination file verification.
- Schema and column mapping validation.

## Engineering Considerations

- Full loads establish the initial historical dataset.
- Destination file naming should prevent accidental overwriting.
- Subsequent executions will use incremental extraction.
- Pipeline execution results should be monitored.
