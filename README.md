# Customer Support Operations & SLA Performance Analytics

## Project Overview

This project analyzes customer support operations to evaluate ticket volume, response and resolution performance, SLA compliance, customer satisfaction, and ticket reopening patterns.

Using Excel, MySQL and Power BI, the project transforms raw customer support data into actionable business insights to help identify operational bottlenecks and opportunities for service improvement.

## Business Objectives

- Analyze customer support ticket volume across different channels and priorities.
- Evaluate first-response and resolution SLA performance.
- Identify queues with the highest SLA breach rates.
- Compare customer satisfaction across support channels.
- Investigate ticket reopening patterns.
- Provide data-driven recommendations to improve support operations.

## Tools & Technologies

- **Microsoft Excel:** Data cleaning, validation and calculated columns.
- **MySQL:** Data storage, SQL queries, aggregations and analytical views.
- **Power BI:** Interactive dashboards, KPI cards and visual analysis.

## Dataset Description

The project uses a customer support ticket dataset containing 4,000 records covering January 2023 to February 2024.

### Key Columns

| Column | Description |
|---|---|
| ticket_id | Unique ticket identifier |
| opened_at | Ticket creation timestamp |
| channel | Customer support channel |
| queue | Assigned support department |
| priority | Ticket priority |
| first_response_min | First response time in minutes |
| resolved_at | Ticket resolution timestamp |
| reopened | Whether the ticket was reopened |
| csat | Customer satisfaction rating |
| resolution_mins_from_timestamps | Calculated resolution duration |

Additional data-quality columns were created during the cleaning process.

## Project Workflow

### 1. Data Cleaning & Preparation — Excel

- Inspected the dataset for missing values and duplicates.
- Validated ticket identifiers and data consistency.
- Identified missing response, resolution and CSAT values.
- Calculated resolution duration using ticket opening and resolution timestamps.
- Created data-quality indicators.
- Preserved decimal precision in calculated time values.

### 2. Database Management — MySQL

- Created the `customer_support_analytics` database.
- Created the `support_tickets` table.
- Imported and validated all 4,000 records.
- Verified missing values and duplicate records.

### 3. SQL Analysis

Performed analysis using:

- SELECT, WHERE and ORDER BY
- GROUP BY and aggregate functions
- COUNT, SUM and AVG
- CASE statements and conditional aggregation
- NULL handling
- Percentage calculations
- Date-based aggregation
- Analytical SQL views

Created the following SQL views:

- `vw_ticket_overview`
- `vw_sla_by_channel`
- `vw_sla_by_queue`
- `vw_monthly_performance`

Additional SQL summaries were created for priority-level SLA performance, CSAT and ticket reopening.

### 4. Power BI Dashboard Development

Developed a three-page analytical dashboard.

**Page 1 — Executive Overview**
- Total tickets
- Resolution rate
- Average first-response time
- Average CSAT
- Ticket volume by channel
- Ticket volume by priority
- Monthly ticket volume trend

**Page 2 — SLA Performance**
- First-response SLA breaches by channel
- Resolution SLA compliance by queue
- First-response SLA compliance by priority
- Resolution SLA compliance by priority
- Resolution SLA breaches by queue

**Page 3 — Customer Experience & Trends**
- Monthly resolution SLA compliance
- Average customer satisfaction by channel
- Ticket reopening rate by queue

## Key Business Insights

### 1. First-Response Performance

- 3,851 tickets had first-response data.
- 1,506 tickets met the assumed 60-minute target.
- First-response SLA compliance was 39.11%.
- The breach rate was 60.89%.

### 2. Resolution Performance

- 3,775 tickets had resolution timestamps.
- 2,569 tickets met the assumed 48-hour target.
- Resolution SLA compliance was 68.05%.
- The breach rate was 31.95%.

### 3. Queue-Level Performance

- Integrations recorded the lowest resolution SLA compliance at 51.77%.
- Technical recorded the highest number of resolution SLA breaches (520).
- Both queues require further operational investigation.

### 4. Priority-Level Performance

- Urgent tickets achieved 94.10% first-response compliance.
- Low-priority tickets achieved only 12.32% first-response compliance.
- Low-priority tickets also had the lowest resolution compliance at 45.48%.

### 5. Customer Satisfaction

- Chat recorded the highest average CSAT at 4.06/5.
- In-app support recorded the lowest average CSAT at 3.89/5.
- Only 30.65% of tickets had CSAT ratings.

### 6. Ticket Reopening

- Billing recorded the highest reopening rate at 8.65%.
- This suggests an opportunity to investigate resolution quality and recurring billing issues.

### 7. Monthly Performance

- August 2023 recorded the highest ticket volume at 333.
- October 2023 recorded the highest monthly resolution SLA breach count at 107.

## Business Recommendations

1. Improve first-response processes through workload monitoring and escalation mechanisms.
2. Investigate operational bottlenecks in Technical and Integrations queues.
3. Monitor ageing low-priority tickets to prevent excessive delays.
4. Review reopened Billing tickets to identify recurring issues.
5. Investigate In-app support delays and customer feedback.
6. Improve CSAT response collection to increase the reliability of customer satisfaction analysis.

## Data Limitations & Assumptions

- The 60-minute first-response target and 48-hour resolution target are project-defined analytical assumptions, not verified company SLA policies.
- Missing resolution timestamps are treated as unresolved for operational reporting.
- Missing CSAT values are excluded from average CSAT calculations.
- CSAT coverage is only 30.65%, so satisfaction findings represent rated tickets only.
- The dataset does not contain agent IDs or customer IDs; therefore, individual agent performance and customer-level retention cannot be evaluated.
- February 2024 contains only 41 tickets and is treated as a partial-month period. It should not be directly compared with complete months.

## Conclusion

This project demonstrates an end-to-end data analytics workflow, from data cleaning and validation to SQL-based analysis and Power BI dashboard development.

The analysis identified significant first-response delays, differences in SLA performance across support queues and priorities, variations in customer satisfaction, and opportunities to improve resolution quality.

The resulting recommendations provide a data-driven foundation for improving customer support operations.

## Skills Demonstrated

Excel | Data Cleaning | MySQL | SQL | Data Analysis | KPI Development | Power BI | Data Visualization | Business Insights | Analytical Thinking

## Dashboard Preview

### 1. Executive Overview

![Executive Overview](screenshots/executive_overview.png)

### 2. SLA Performance

![SLA Performance](screenshots/sla_performance.png)

### 3. Customer Experience & Trends

![Customer Experience & Trends](screenshots/customer_experience.png)
