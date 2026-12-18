# Healthcare-Appointment-Analysis(SQL)

## Project overview

This project analyses the fictional appointment data for **HealthFirst Clinic** using SQL.

## Objective
To analyse appointment data and help the clinic understand waiting times, appointment outcomes and treatment costs.

## Business problem

The clinic manager wants to understand:

- How long patients wait, and whether some departments have longer waits than others
- How many appointments are completed, cancelled or missed
- Which appointments bring in the most revenue


## Dataset

The dataset contains **12 fictional appointments** across 4 departments.
**No real patient information is used.**

| Column | Description |
|---|---|
| AppointmentID | Unique identifier for each appointment |
| Age | Patient's age |
| Department | Cardiology, Dermatology, GP or Orthopaedics |
| Type | New or Follow-up appointment |
| WaitMinutes | Time the patient waited, in minutes |
| Status | Completed, Cancelled or No-show |
| Cost | Cost of the appointment in £ (£0 if not completed) |


## SQL concepts I used

- Aggregate functions: `COUNT`, `AVG`, `ROUND`
- Filtering with `WHERE` and `IN`
- Subqueries
- `CASE` statements to create categories
- `GROUP BY` to compare groups

## Key findings

- **Orthopaedics has the longest waits:** Average of 56.67 minutes, compared with
  21.25 minutes for GP and a clinic average of 36.25 minutes.
- **25% of appointments did not go ahead:** 3 of 12 were cancelled or no-shows. All
  three involved patients aged over 60 and generated no revenue.
- **Appointment type has little effect on waiting time:** new and follow-up
  appointments differed by only about 1 minute, but new appointments had a higher
  average cost (£101.43 vs £92.00).
- **Missed appointments lower the average cost:** cancelled and no-show appointments
  are recorded as £0, so completed appointments are worth more than the overall
  average suggests.

Full recommendations are in [`insights/business_insights.md`](insights/business_insights.md).

## Repository structure

```
healthcare-appointment-analysis/
├── README.md
├── data/
│   └── appointments.csv
├── sql/
│   ├── 01_create_table.sql
│   ├── 02_business_questions.sql
│   └── 03_analysis.sql
└── insights/
    └── business_insights.md
```

## Tools

- SQLite
- GitHub


[LinkedIn](www.linkedin.com/in/gayathri-raja-187883352)
