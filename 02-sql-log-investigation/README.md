# Project 2: SQL Security Log Investigation

## Scenario
Following alerts of suspicious login activity and potential unauthorized access, I queried the organization's relational database (`log_in_attempts` and `employees` tables) to isolate after-hours login failures, non-corporate IP origins, and specific departmental accounts requiring security review.

## Tools & Concepts Used
- **Language:** SQL
- **Core Concepts:** Data Filtering (`WHERE`, `AND`, `OR`, `NOT`), Pattern Matching (`LIKE`), Table Joins (`INNER JOIN`, `LEFT JOIN`), Aggregate Functions (`COUNT`, `GROUP BY`).

## Key Investigation Steps
1. **After-Hours Activity:** Filtered login attempts occurring outside normal business hours (`> '18:00:00'`) that resulted in failed authentication (`success = FALSE`).
2. **Geographic & IP Filtering:** Isolated login attempts originating from external/unrecognized country codes (`country NOT LIKE 'GR%'` and `'US%'`).
3. **Employee Correlation:** Joined `log_in_attempts` with the `employees` table on `username` to identify affected departments and escalate compromised accounts.
