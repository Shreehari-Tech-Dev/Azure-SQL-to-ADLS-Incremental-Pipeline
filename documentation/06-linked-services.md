# Azure Data Factory Linked Services

## Overview

Linked Services define connection information required by Azure Data Factory to communicate with external data stores.

Two Linked Services were configured for this project.

## 1. SQL Server Linked Service

| Property | Configuration |
|---|---|
| Name | ls_sqlserver_retail_source |
| Connector | SQL Server |
| Database | RetailOperationsDB |
| Authentication | SQL Authentication |
| Integration Runtime | shir-retail-sql-dev-01 |

Purpose:

Establish connectivity between Azure Data Factory and the local SQL Server source database.

## 2. ADLS Gen2 Linked Service

| Property | Configuration |
|---|---|
| Name | ls_adls_retail_storage |
| Connector | Azure Data Lake Storage Gen2 |
| Authentication | Managed Identity |
| Integration Runtime | AutoResolveIntegrationRuntime |

Purpose:

Enable Azure Data Factory to write extracted data into Azure Data Lake Storage Gen2.

## Security Implementation

- Dedicated SQL Server read-only account.
- Azure Data Factory Managed Identity.
- Storage Blob Data Contributor role.
- No storage account access keys embedded in pipeline configuration.

## Connectivity Validation

Both Linked Services were tested successfully in Azure Data Factory.

## Architecture

```text
SQL Server
    |
    |
SQL Server Linked Service
    |
    |
Azure Data Factory
    |
    |
ADLS Gen2 Linked Service
    |
    |
Azure Data Lake Storage Gen2
```
