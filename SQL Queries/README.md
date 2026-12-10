# SQL Queries Execution Guide

This directory contains the 19 analytical and operational SQL queries developed for `hospital_database`, along with a pre-flight data integrity script.

## Recommended Execution Order

1. **`verification_checks.sql`** — Run first to confirm row counts, referential integrity, and domain constraints across all 10 tables.
2. **`queries1-4.sql`** — Basic retrieval and sorting queries (doctors by hospital, prescriptions by patient/doctor).
3. **`queries_5-9.sql`** — Data modification (`INSERT`/`UPDATE`) and multi-table `JOIN` queries.
4. **`queries_10-19.sql`** — Advanced filtering, aggregation, subqueries, and hospital-level analytics.

## Notes for MySQL Workbench Users

* **Schema Selection:** Ensure `USE hospital_database;` is executed before running individual query blocks.
* **Safe Update Mode (Query 6):** Query 6 updates a patient address using `patient_id` (a primary key), which is permitted under MySQL Safe Update Mode. If modifying queries to filter by non-key columns, temporarily disable safe mode with `SET SQL_SAFE_UPDATES = 0;`.
* **Re-running Query 5:** If running the `INSERT` statement in Query 5 multiple times during testing, delete the test record (`P601`) first to avoid a duplicate primary key error.
