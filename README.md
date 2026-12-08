# Hospital Relational Database & Analytics Queries (PostgreSQL & SQL Server)

A normalized 21-table relational database schema and analytical SQL reporting suite implemented in both **PostgreSQL** and **Microsoft SQL Server (T-SQL)**. Designed to manage hospital admissions, bed allocations, physician caseloads, clinical treatments, lab results, and multi-payer patient billing.

## Repository Files
* **PostgreSQL:** `postgre-schema.sql` (DDL), `postgre-seed-data.sql` (mock records), and `postgre-queries.sql` (analytical reports).
* **Microsoft SQL Server (T-SQL):** `sql-server-schema.sql` (DDL), `sql-server-seed-data.sql` (mock records), and `sql-server-queries.sql` (analytical reports).

## Database Architecture (`schema.sql`)
* **21 Normalized Tables:** Models core entities (`patient`, `physician`, `admission`, `room`, `bed`, `treatment`, `lab_results`, `patient_charge`) alongside many-to-many bridge tables (`patient_financial_source`, `admission_physician`, `charge_coverage`) with composite primary keys.
* **Historical Audit & Archiving:** Includes dedicated audit tables (`patient_archive`, `allocation_history`, `appointment_history`, `cost_item_history`) for historical price snapshots and contact-tracing logs.
* **Referential Integrity:** Enforces `PRIMARY KEY`, `FOREIGN KEY`, `NOT NULL`, auto-incrementing keys, and `DEFAULT` constraints across all entities.

## Analytical Reporting Queries (`queries.sql`)
* **Hospital Capacity & Bed Utilization:** Computes real-time room occupancy, bed-level availability, empty room counts by room type (`NOT IN` subqueries), and daily discharge tracking using `LEFT JOIN` and `GROUP BY`.
* **Physician Caseloads & Care Tracking:** Joins active admissions, physicians, and bed assignments to generate live ward rosters, treatment schedules, and past vs. upcoming appointment metrics.

## Tech Stack
* **Database Engines:** PostgreSQL, Microsoft SQL Server (T-SQL)
* **Concepts:** 3NF Normalization, Composite Keys, Audit Logging, Multi-Table Joins, Subqueries, Cross-Dialect SQL

## Attribution
* **Database Schema (`*-schema.sql`) & Analytical Queries (`*-queries.sql`):** Authored by Mackinley Price.
* **Mock Seed Data (`*-seed-data.sql`):** Authored by project group teammate.
