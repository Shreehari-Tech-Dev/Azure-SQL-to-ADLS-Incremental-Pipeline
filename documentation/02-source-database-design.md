# Source Database Design

## Overview

The source system is a SQL Server database representing a retail business's operational environment.

Database Name: `RetailOperationsDB`

## Database Tables

| Table | Description | Primary Key |
|---|---|---|
| Customers | Customer master information | CustomerID |
| Products | Product master information | ProductID |
| Orders | Customer order transactions | OrderID |
| OrderDetails | Individual order line items | OrderDetailID |
| WatermarkControl | Incremental extraction tracking | TableName |

## Data Relationships

- Customers to Orders: One-to-Many.
- Orders to OrderDetails: One-to-Many.
- Products to OrderDetails: One-to-Many.

## Incremental Loading Strategy

Each operational source table contains:

- CreatedDate
- ModifiedDate

The ModifiedDate column identifies records that have been inserted or updated since the previous successful extraction window.

## Watermark Management

The WatermarkControl table stores:

- TableName
- LastWatermarkValue
- LastLoadDate
- LoadStatus

This enables independent incremental tracking for each source table.

## Business Scenario

The retail business requires historical data ingestion followed by incremental extraction of newly inserted and modified records.

The solution aims to reduce unnecessary source-system reads while maintaining reliable data movement.
