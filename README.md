# Data Engineering & Analysis Project

##  Phase 1: SQL Database Systems
Developed relational schemas for Hotel and Clinic Management systems.
- **Approach:** Implemented normalized tables with Primary and Foreign Key constraints.
- **Key Logic:** Used Window Functions (`RANK`, `DENSE_RANK`) and Common Table Expressions (CTEs) to solve complex business queries like "Second Highest Bill" and "Monthly Revenue Trends."
- **Tools:** PostgreSQL / SQLite.

##  Phase 2: Spreadsheet Proficiency
Analyzed ticket and feedback data to measure operational efficiency.
- **Data Reconciliation:** Used `VLOOKUP` to map feedback to ticket timestamps via `cms_id`.
- **Time Analysis:** Applied integer arithmetic `INT()` and `HOUR()` functions to identify resolution speed.
- **Aggregation:** Created Pivot Tables to calculate outlet-wise performance for same-day and same-hour closures.

##  Phase 3: Python Scripting
Built utility scripts for data preprocessing.
- **Time Converter:** Converts string timestamps into standardized datetime objects.
- **Duplicate Remover:** Cleans datasets by identifying and removing redundant entries based on unique identifiers.