# Database Engineering

## Overview

This phase prepares the SQL Server source database for incremental data extraction.

## 1. Data Integrity

Implemented:

- Primary key constraints.
- Foreign key constraints.
- NOT NULL constraints.
- CHECK constraints.
- Default constraints.

## 2. Change Tracking Through ModifiedDate

The source tables maintain a ModifiedDate column.

SQL Server triggers automatically update ModifiedDate whenever existing records are modified.

## 3. Indexing Strategy

Nonclustered indexes were created on ModifiedDate columns to support incremental extraction queries.

## 4. Watermark Control

A centralized WatermarkControl table maintains the extraction progress independently for each source table.

## 5. Extraction Logic

The incremental extraction pattern is:

```sql
SELECT *
FROM Customers
WHERE ModifiedDate > @LastWatermark
AND ModifiedDate <= @CurrentWatermark;
```

The extraction window identifies records modified after the previous watermark and up to the current extraction cutoff.

## Engineering Considerations

- Watermarks must advance only after successful ingestion.
- Extraction should support retry and recovery.
- Duplicate processing must be handled safely.
- Timestamp boundary conditions must be considered.
- Source data changes must be captured consistently.
