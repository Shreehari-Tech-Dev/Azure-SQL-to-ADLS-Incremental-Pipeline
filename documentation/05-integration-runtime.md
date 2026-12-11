# Self-Hosted Integration Runtime

## Overview

Self-Hosted Integration Runtime enables Azure Data Factory to communicate with data sources hosted in private or on-premises environments.

## Configuration

| Property | Value |
|---|---|
| Integration Runtime Type | Self-Hosted |
| Name | shir-retail-sql-dev-01 |
| Source | Local SQL Server |
| Orchestration | Azure Data Factory |

## Architecture

```text
Local SQL Server
       |
       |
Self-Hosted Integration Runtime
       |
       |
Azure Data Factory
       |
       |
ADLS Gen2
```

## Responsibilities

- Establish connectivity with local SQL Server.
- Execute supported data movement operations.
- Provide secure communication between local infrastructure and Azure Data Factory.
- Support hybrid data integration.

## Validation

The Integration Runtime was registered with Azure Data Factory and its running status was verified.

## Security

Integration Runtime authentication keys must remain confidential and must never be committed to source control.
