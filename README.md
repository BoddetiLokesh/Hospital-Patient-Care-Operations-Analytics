# Hospital Patient Care Operations Analytics

A SQL project built with **MySQL** to explore hospital operational data and turn raw records into insights about appointments, treatment outcomes, waiting times, doctor workload and room utilization.

**Author:** Lokesh Boddeti | Aspiring Data Scientist

**LinkedIn:** [linkedin.com/in/lokeshboddeti](https://www.linkedin.com/in/lokeshboddeti)

**GitHub:** [github.com/BoddetiLokesh](https://github.com/BoddetiLokesh)

---

## Project Objective

To analyze hospital operational data, explore patient care patterns, and show how SQL can turn raw data into insights that support better decision-making.

## Dataset Overview

| Metric | Count |
|---|---|
| Registered patients | 400 |
| Appointments | 3,000 |
| Treatment records | 3,500 |
| Doctors | 80 |
| Rooms | 50 |

## Database Structure

The database has **5 interconnected tables**, linked through primary and foreign keys:

| Table | Description |
|---|---|
| Patients | Registered patient details |
| Doctors | Doctor details |
| Appointments | Appointments linking patients with doctors |
| Treatments | Treatment records connecting appointments, doctors and rooms |
| Rooms | Room types and equipment |

## Business Questions Explored

- **Patient and appointment patterns:** Which cities generate the most appointments? How does demand vary by month, patient type and booking channel?
- **Treatment outcomes:** What share of treatments are completed, cancelled, rescheduled, no-show or still in progress?
- **Doctor workload:** Which doctors handle the most treatments? How does average treatment duration vary?
- **Room utilization:** Which room types and equipment combinations are used most often?
- **Waiting time and repeat attempts:** How long do patients wait, and which multi-attempt appointments show longer waits?

## SQL Concepts Used

| Area | Concepts |
|---|---|
| Querying and filtering | `SELECT`, `WHERE`, `ORDER BY`, `DISTINCT` |
| Combining data | `INNER JOIN` |
| Summarizing data | `GROUP BY`, `HAVING`, `COUNT`, `SUM`, `AVG` |
| Time-based analysis | `MONTH()`, `YEAR()` |
| Database design | Primary keys and foreign keys |

### Example Query

Booking volume by channel:

```sql
SELECT booking_channel,
       COUNT(*) AS appointment_volume
FROM appointments
GROUP BY booking_channel
ORDER BY appointment_volume DESC;
```

## Key Findings

- About **70%** of treatment records were completed (2,464 of 3,500).
- The **App** was the leading booking channel, with **887** appointments.
- Average treatment waiting time was about **15.6 minutes**.
- The busiest doctor, **D080**, handled **66** treatments.
- Routine consultations accounted for **860** appointments, about 29% of all appointments.
- **Consultations** had the highest counts of rescheduled (**132**), cancelled (**113**) and no-show (**107**) records.
- Consultation rooms with X-Ray equipment recorded **304** treatments; Minor Surgery rooms with standard equipment recorded **300**.
- Average waiting times were similar across priority levels (about 15.5 to 16.0 minutes). Urgent cases averaged slightly longer waits than routine cases in this dataset.

> These are descriptive findings from the project dataset, not clinical conclusions.

## Recommendations

- Review consultation workflows and explore reminders or simpler rescheduling to reduce no-shows and cancellations.
- Keep App and Website booking channels reliable, as digital channels account for a substantial share of appointments.
- Review doctor workload distribution and check whether appointment allocation can be balanced.
- Examine urgent-case workflows, because urgent appointments did not show shorter average waits in this dataset.
- Monitor room and equipment utilization to support capacity planning.

## Repository Structure

```
.
├── README.md
├── database.sql/        # Table creation and data scripts
├── queries.sql/         # Analysis queries
└── Hospital_Patient_Care_Operations_Analytics.ppt   # Project presentation
```

## How to Run

1. Install **MySQL** and MySQL Workbench (or any MySQL client).
2. Create a new database and run the table creation and data scripts from the `database` folder.
3. Run the queries from the `queries` folder to reproduce the analysis.

## What I Learned

- Writing SQL queries with joins, aggregation and date functions
- Working with a relational database and its keys
- Validating query results
- Turning query output into business-focused observations

## Feedback

Feedback and suggestions are welcome. Feel free to connect with me on [LinkedIn](https://www.linkedin.com/in/lokeshboddeti).
