# Gravity Books Data Mart & SSAS Analytical Cubes

## 📖 Overview & Source System
This repository contains a comprehensive, end-to-end Data Engineering and Business Intelligence solution for **Gravity Books**. The project transitions core operational data from an Online Transaction Processing (OLTP) source system into a robust, high-performance Analytical System designed to empower data-driven decisions and deeply analyze book sales.

### Source OLTP Schema
The foundation of our analytical pipeline relies on carefully capturing the highly-normalized transactional data. Below is the source schema diagram, detailing the operational tables (orders, customers, books, shipping, etc.) that feed our reporting needs:

![Source OLTP Schema](./images/source-schema.png)

## 🎯 Business Needs
The primary objective of this project is to implement a responsive, high-performance data solution. Gravity Books requires fast, pre-aggregated answers to critical business questions, such as:
- Which books generate the highest revenue?
- Which publishers do our customers buy from the most?
- Which quarter or month of the year sees the highest sales volume?
- What is the most popular shipping method and its cost efficiency?

## 🛠️ Technology Stack
- **Database Engine**: SQL Server Standard Developer 2025
- **Development Environment**: Visual Studio 2026 Community Edition
- **Data Tools**: SQL Server Data Tools (SSDT)
- **Integration**: SQL Server Integration Services (SSIS) Engine & VS Extension
- **Analysis**: SQL Server Analysis Services (SSAS) Engine & VS Extension

## 🏗️ Data Modeling Strategy
Our data architecture follows a sequential, robust mechanism to ensure clarity and precision:
1. **Conceptual Data Model**: Capturing high-level business requirements and rules.
2. **Logical Data Model**: Detailing technical and performance requirements, providing a big picture of the system architecture without implementation details.
3. **Physical Data Model**: Implementing the final schema tailored for the target data warehouse environment. This outcome structurally organizes our metrics and attributes into dimensional entities.

### Data Mart Star Schema
Guided by Kimball's dimensional modeling techniques, the resulting architecture is a denormalized Star Schema containing fact tables linked with dimensions. This design guarantees simplified, intuitive querying and high query performance:

![Gravity Books Data Mart Star Schema](./images/gravity-books-data-mart-schema.png)

## 🚀 Project Flow & Implementation

### 1. Data Mart Schema Construction (SSMS)
Before initiating any data pipelines, the physical Data Mart star schema was constructed explicitly using SQL scripts. These scripts were executed systematically in SQL Server Management Studio (SSMS) to establish the precise dimensional architecture, surrogate keys, constraints, and relationships needed to accommodate the data warehouse.

### 2. Data Mart ETL Pipeline (SSIS)
We populated the Data Mart specifically for Sales using SQL Server Integration Services (SSIS). The SSIS packages implement robust Extract, Transform, and Load (ETL) pipelines to seamlessly integrate data from the OLTP source system into the newly structured Data Mart.

**Key SSIS Implementation Steps:**
1. **Environment Setup:** Established OLE DB Connection Managers to handle OLTP sources and DW destinations universally.
2. **Incremental Load Architecture:** Implemented a watermark-based incremental load using an SSIS Variable (`MaxOrderDate`) to dynamically query and extract only newly placed orders, keeping daily runs extremely fast.
3. **Advanced Dimension Processing:**
   - **Static Calendar Scripting:** Instantiated `DimDate` mathematically using T-SQL.
   - **Type 1 Slowly Changing Dimensions (SCDs):** Processed `DimShippingMethod` and `DimBook` allowing in-place attributes overwrites.
   - **Type 2 Slowly Changing Dimensions:** Implemented historical tracking for `DimLocation` and `DimCustomer` (email attribute) to preserve point-in-time order accuracy.
4. **Fact Table Orchestration:**
   - **Proportional Cost Allocation:** Engineered a Derived Column transformation to precisely split order-level shipping costs gracefully across order lines proportionally to their weight in line price.
   - **Optimized Lookups:** Configured full-cache Memory Lookups to rapidly resolve business keys into surrogate keys integer matches (`DimBook`, `DimCustomer`, `DimLocation`, `DimShippingMethod`) prior to writing to the `FactSales` destination.

![SSIS Packages](./images/ssis-packages.jpg)
### Fact Table Data Flow in SSIS
![Fact Table Data Flow in SSIS](./images/fact-table-data-flow-ssis.jpeg)
### SSIS Logs
![SSIS Logs](./images/ssis-logs.jpeg)

### 3. Analytical Cubes (SSAS)
To provide fast, pre-aggregated data and rapid querying capabilities, we developed multi-dimensional data structures using SQL Server Analysis Services (SSAS). These analytical cubes empower end-users with slicing, dicing, and seamless drill-down functionalities.

**Key SSAS Implementation Steps:**
1. **Data Source Integration:** Defined the Data Mart as a single Data Source and mapped the corresponding Data Source View (DSV) along with star schema foreign-key relationships.
2. **Cube Generation Algorithm:** Walked through the Cube Wizard to automatically detect fact and dimension tables and auto-generate the base cube model with target measures (`Price`, `Shipping Cost`, and `Fact Sales Count`).
3. **Custom Hierarchies:** Designed a Calendar Drill-down path on `DimDate` (`Year → Quarter → Month → Day`) allowing users to interact with detailed time-series views dynamically.
4. **Verification & Deployment:** Confirmed dimension usage as regular joins, deployed the cube locally via VS/SSMS, triggered data processing, and built validation queries leveraging MDX to demonstrate correct external accessibility.

![SSAS Cubes](./images/ssas-cubes.jpeg)
