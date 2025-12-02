# PlatinumRx Assignment README

This document summarizes the tasks completed for the PlatinumRx data analyst assignment, detailing the approach followed for each section.

---

## SQL Proficiency

### Hotel Management System (SQL A)

**Tasks:**

- **Task 1: Last booked room for every user**  
  **Steps followed:**  
  - Created the `users` and `bookings` tables as per schema.  
  - Used a subquery to find the latest booking date per user.  
  - Joined with `bookings` table to get the corresponding room number.  
  - Joined with `users` table to list user IDs and last booked rooms.

- **Task 2 to 5: Various billing and ordering analytics**  
  **Steps followed:**  
  - Used date range filtering on bookings and billing tables.  
  - Aggregated billing amounts using `SUM` and grouped by booking or bill IDs.  
  - Applied window functions (`RANK`, `DENSE_RANK`) to find rankings by month and customer.  
  - Ensured queries handle absence of data gracefully (empty results tested).

---

### Clinic Management System (SQL B)

**Tasks:**

- Created tables for `clinics`, `customer`, `clinic_sales`, and `expenses`, inserting exact sample data provided.  
- Executed revenue, customer value, and profitability queries:  
  **Steps followed:**  
  - Calculated revenue grouped by sales channels and years.  
  - Aggregated customer spending to find top 10 customers.  
  - Computed month-wise revenue, expenses, profit, and assigned profitability status with conditional logic.  
  - Used `WITH` clauses and window functions to rank clinics based on profitability by city and state.  
  - Filtered results to get most profitable and second least profitable clinics as requested.

---

## Spreadsheet Proficiency

**Tasks:**

- **Populating `ticket_created_at` in FEEDBACKS sheet:**  
  **Steps:**  
  - Created `INDEX/MATCH` formula matching `cms_id` in feedbacks with `cms_id` in tickets.  
  - Pulled corresponding `created_at` from tickets to feedbacks.

- **Date and hour extraction for ticket created and closed timestamps:**  
  **Steps:**  
  - Used `DATEVALUE`, `LEFT`, and `MID` functions to convert text datetime strings into date and time values.  
  - Applied `INT()` to extract date part and `HOUR()` to get the hour part for analysis.  
  - Created boolean helper columns for tickets closed on the same day and closed in the same hour as created.

- **Summarizing counts of tickets per outlet:**  
  **Steps:**  
  - Created distinct list of outlets.  
  - Used `COUNTIFS` formulas leveraging helper columns to count tickets for same day and same hour conditions by outlet.

---

## Python Proficiency

**Tasks:**

- **Convert minutes into readable hours and minutes:**  
  **Steps:**  
  - Calculated integer division and remainder to separate hours and leftover minutes.  
  - Constructed output string conditionally formatting “hr” pluralization.

- **Remove duplicates from string using a loop:**  
  **Steps:**  
  - Initialized empty string for unique characters.  
  - Iterated over input string characters.  
  - Appended character only if not already present to unique string.

- Sample inputs tested and outputs validated as expected.

---

# Notes

- All SQL scripts are ready to run on standard MySQL setups, assuming minor adaptations for version-specific syntax if required.  
- The spreadsheet file is prepared for Excel 2016+ with dynamic formulas and sample data populated.  
- Python scripts are compatible with Python 3.x.


