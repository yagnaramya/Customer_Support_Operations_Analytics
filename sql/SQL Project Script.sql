CREATE DATABASE customer_support_analytics;
USE customer_support_analytics;
CREATE TABLE support_tickets(ticket_id VARCHAR(20) PRIMARY KEY, opened_at DATETIME NOT NULL,channel VARCHAR(30),
				queue VARCHAR(50), priority VARCHAR(20), subject VARCHAR(255), first_response_min DECIMAL(10,2),
                resolved_at DATETIME NULL, reopened VARCHAR(5), csat DECIMAL(3,2) NULL, resolution_mins_from_timestamps DECIMAL(10,2),
                response_data_quality VARCHAR(20), resolution_data_quality VARCHAR(20), csat_data_quality VARCHAR(20), duplicate_check VARCHAR(20));
SELECT * FROM support_tickets;

-- Ticket Volume Analysis by channels
SELECT channel, COUNT(*) AS total_tickets FROM support_tickets
GROUP BY channel
ORDER BY total_tickets DESC;

-- Priority wise ticket Analysis
SELECT priority, COUNT(*) AS total_tickets, 
ROUND(COUNT(*)*100.0/(SELECT COUNT(*) FROM support_tickets),2) AS percentage FROM support_tickets
GROUP BY priority ORDER BY total_tickets DESC;

-- First Response Time Analysis
SELECT channel, COUNT(first_response_min) AS tickets_with_response,
ROUND(AVG(first_response_min),2) AS avg_response_minutes,
ROUND(MAX(first_response_min),2) AS max_response_minutes FROM support_tickets
GROUP BY channel ORDER BY avg_response_minutes DESC;

-- Resolution Time Analysis
SELECT queue, COUNT(resolution_mins_from_timestamps) AS resolved_tickets,
ROUND(AVG(resolution_mins_from_timestamps), 2) AS avg_resolution_minutes,
ROUND(MIN(resolution_mins_from_timestamps), 2) AS min_resolution_minutes,
ROUND(MAX(resolution_mins_from_timestamps), 2) AS max_resolution_minutes FROM support_tickets
GROUP BY queue ORDER BY avg_resolution_minutes DESC;

-- Customer Satisfaction (CSAT) Analysis
SELECT channel, COUNT(csat) AS rated_tickets, ROUND(AVG(csat), 2) AS average_csat,
    ROUND(MIN(csat), 2) AS lowest_csat, ROUND(MAX(csat), 2) AS highest_csat FROM support_tickets
    WHERE csat IS NOT NULL GROUP BY channel ORDER BY average_csat DESC;
    
-- Reopened Ticket Analysis
SELECT queue, COUNT(*) AS total_tickets, SUM(reopened = 'TRUE') AS reopened_tickets,
ROUND(SUM(reopened = 'TRUE') * 100.0 / COUNT(*),2) AS reopened_percentage FROM support_tickets
GROUP BY queue ORDER BY reopened_percentage DESC;

-- Overall Operational Performance
SELECT COUNT(*) AS total_tickets, COUNT(resolved_at) AS resolved_tickets,
COUNT(*) - COUNT(resolved_at) AS unresolved_tickets,
ROUND(COUNT(resolved_at) * 100.0 / COUNT(*),2) AS resolution_percentage,
SUM(reopened = 'TRUE') AS reopened_tickets,
ROUND(SUM(reopened = 'TRUE') * 100.0 / COUNT(*),2) AS reopened_percentage,
ROUND(AVG(first_response_min), 2) AS avg_first_response_minutes,
ROUND(AVG(resolution_mins_from_timestamps), 2) AS avg_resolution_minutes,
ROUND(AVG(csat), 2) AS avg_csat FROM support_tickets;

-- First Response SLA
SELECT COUNT(*) AS total_tickets, COUNT(first_response_min) AS tickets_with_response,
SUM(CASE WHEN first_response_min <= 60 THEN 1 ELSE 0 END) AS sla_met,
SUM(CASE WHEN first_response_min > 60 THEN 1 ELSE 0 END) AS sla_breached,
ROUND(SUM(CASE WHEN first_response_min <= 60 THEN 1 ELSE 0 END) * 100.0 /COUNT(first_response_min),2) 
AS response_sla_compliance_percentage FROM support_tickets;

-- Resolution SLA Compliance
SELECT COUNT(*) AS total_tickets,COUNT(resolution_mins_from_timestamps) AS resolved_tickets,
SUM(CASE WHEN resolution_mins_from_timestamps <= 2880 THEN 1 ELSE 0 END) AS sla_met,
SUM(CASE WHEN resolution_mins_from_timestamps > 2880 THEN 1 ELSE 0 END) AS sla_breached,
ROUND(SUM(CASE WHEN resolution_mins_from_timestamps <= 2880 THEN 1 ELSE 0 END) * 100.0 /
 COUNT(resolution_mins_from_timestamps),2) AS resolution_sla_compliance_percentage FROM support_tickets;
 
 -- Queue-wise Resolution SLA Performance
 SELECT queue,COUNT(resolution_mins_from_timestamps) AS resolved_tickets,
SUM(CASE WHEN resolution_mins_from_timestamps <= 2880 THEN 1 ELSE 0 END) AS sla_met,
SUM(CASE WHEN resolution_mins_from_timestamps > 2880 THEN 1 ELSE 0 END) AS sla_breached,
ROUND(SUM(CASE WHEN resolution_mins_from_timestamps <= 2880 THEN 1 ELSE 0 END) * 100.0 /
	COUNT(resolution_mins_from_timestamps),2) AS sla_compliance_percentage FROM support_tickets
GROUP BY queue ORDER BY sla_compliance_percentage ASC;

-- First Response SLA by channel
SELECT channel,COUNT(first_response_min) AS tickets_with_response,
SUM(CASE WHEN first_response_min <= 60 THEN 1 ELSE 0 END) AS sla_met,
SUM(CASE WHEN first_response_min > 60 THEN 1 ELSE 0 END) AS sla_breached,
ROUND(SUM(CASE WHEN first_response_min <= 60 THEN 1 ELSE 0 END) * 100.0 /COUNT(first_response_min),2)
AS sla_compliance_percentage FROM support_tickets GROUP BY channel
ORDER BY sla_compliance_percentage ASC;

-- Resolution SLA by priority
SELECT priority, COUNT(resolution_mins_from_timestamps) AS resolved_tickets,
SUM(CASE WHEN resolution_mins_from_timestamps <= 2880 THEN 1 ELSE 0 END) AS sla_met,
SUM(CASE WHEN resolution_mins_from_timestamps > 2880 THEN 1 ELSE 0 END) AS sla_breached,
ROUND(SUM(CASE WHEN resolution_mins_from_timestamps <= 2880 THEN 1 ELSE 0 END) * 100.0 /
        COUNT(resolution_mins_from_timestamps),2) AS sla_compliance_percentage FROM support_tickets
GROUP BY priority ORDER BY sla_compliance_percentage DESC;

-- First Response SLA by Priority
SELECT priority, COUNT(first_response_min) AS tickets_with_response,
SUM(CASE WHEN first_response_min <= 60 THEN 1 ELSE 0 END) AS sla_met,
SUM(CASE WHEN first_response_min > 60 THEN 1 ELSE 0 END) AS sla_breached,
ROUND(SUM(CASE WHEN first_response_min <= 60 THEN 1 ELSE 0 END) * 100.0 /COUNT(first_response_min),
        2) AS sla_compliance_percentage FROM support_tickets
GROUP BY priority ORDER BY sla_compliance_percentage DESC;

-- Monthly ticket Volume
SELECT DATE_FORMAT(opened_at, '%Y-%m') AS ticket_month, COUNT(*) AS total_tickets
FROM support_tickets GROUP BY DATE_FORMAT(opened_at, '%Y-%m') ORDER BY ticket_month;

-- Monthly SLA Performance
SELECT DATE_FORMAT(opened_at, '%Y-%m') AS ticket_month,COUNT(resolution_mins_from_timestamps) AS resolved_tickets,
SUM(CASE WHEN resolution_mins_from_timestamps <= 2880 THEN 1 ELSE 0 END) AS sla_met,
SUM(CASE WHEN resolution_mins_from_timestamps > 2880 THEN 1 ELSE 0 END) AS sla_breached,
ROUND(SUM(CASE WHEN resolution_mins_from_timestamps <= 2880 THEN 1 ELSE 0 END) * 100.0 /
	COUNT(resolution_mins_from_timestamps),2) AS sla_compliance_percentage
FROM support_tickets GROUP BY DATE_FORMAT(opened_at, '%Y-%m') ORDER BY ticket_month;

-- Views
USE customer_support_analytics;
CREATE OR REPLACE VIEW vw_ticket_overview AS
SELECT COUNT(*) AS total_tickets, COUNT(resolved_at) AS resolved_tickets,
COUNT(*) - COUNT(resolved_at) AS unresolved_tickets,
ROUND(COUNT(resolved_at) * 100.0 / COUNT(*), 2) AS resolution_percentage,
SUM(reopened = 'TRUE') AS reopened_tickets, ROUND(SUM(reopened = 'TRUE') * 100.0 / COUNT(*), 2) AS reopened_percentage,
ROUND(AVG(first_response_min), 2) AS avg_first_response_minutes,
ROUND(AVG(resolution_mins_from_timestamps), 2) AS avg_resolution_minutes,
ROUND(AVG(csat), 2) AS avg_csat, COUNT(csat) AS rated_tickets,
ROUND(COUNT(csat) * 100.0 / COUNT(*), 2) AS csat_coverage_percentage FROM support_tickets;

SELECT * FROM vw_ticket_overview;

-- Channel wise SLA View
CREATE OR REPLACE VIEW vw_sla_by_channel AS
SELECT channel,COUNT(*) AS total_tickets,COUNT(first_response_min) AS tickets_with_response,
SUM(CASE WHEN first_response_min <= 60 THEN 1 ELSE 0 END) AS response_sla_met,
SUM(CASE WHEN first_response_min > 60 THEN 1 ELSE 0 END) AS response_sla_breached,
ROUND(SUM(CASE WHEN first_response_min <= 60 THEN 1 ELSE 0 END) * 100.0 /COUNT(first_response_min),2) AS response_sla_compliance,
COUNT(resolution_mins_from_timestamps) AS tickets_with_resolution,
SUM(CASE WHEN resolution_mins_from_timestamps <= 2880 THEN 1 ELSE 0 END) AS resolution_sla_met,
SUM(CASE WHEN resolution_mins_from_timestamps > 2880 THEN 1 ELSE 0 END) AS resolution_sla_breached,
ROUND(SUM(CASE WHEN resolution_mins_from_timestamps <= 2880 THEN 1 ELSE 0 END) * 100.0 /COUNT(resolution_mins_from_timestamps),2) AS resolution_sla_compliance
FROM support_tickets GROUP BY channel;

SELECT * FROM vw_sla_by_channel ORDER BY response_sla_compliance;

-- Queue wise SLA View
CREATE OR REPLACE VIEW vw_sla_by_queue AS
SELECT queue,COUNT(*) AS total_tickets,COUNT(resolution_mins_from_timestamps) AS resolved_tickets,
SUM(CASE WHEN resolution_mins_from_timestamps <= 2880 THEN 1 ELSE 0 END) AS sla_met,
SUM(CASE WHEN resolution_mins_from_timestamps > 2880 THEN 1 ELSE 0 END) AS sla_breached,
ROUND(SUM(CASE WHEN resolution_mins_from_timestamps <= 2880 THEN 1 ELSE 0 END) * 100.0 /
        COUNT(resolution_mins_from_timestamps),2) AS sla_compliance_percentage,
ROUND(AVG(resolution_mins_from_timestamps), 2) AS avg_resolution_minutes
FROM support_tickets GROUP BY queue;
SELECT * FROM vw_sla_by_queue ORDER BY sla_compliance_percentage ASC;

-- Monthly Performance View
CREATE OR REPLACE VIEW vw_monthly_performance AS
SELECT DATE_FORMAT(opened_at, '%Y-%m') AS ticket_month,COUNT(*) AS total_tickets,
COUNT(resolution_mins_from_timestamps) AS resolved_tickets,
SUM(CASE WHEN resolution_mins_from_timestamps <= 2880 THEN 1 ELSE 0 END) AS resolution_sla_met,
SUM(CASE WHEN resolution_mins_from_timestamps > 2880 THEN 1 ELSE 0 END) AS resolution_sla_breached,
ROUND(SUM(CASE WHEN resolution_mins_from_timestamps <= 2880 THEN 1 ELSE 0 END) * 100.0 /
        COUNT(resolution_mins_from_timestamps),2) AS resolution_sla_compliance,
ROUND(AVG(first_response_min), 2) AS avg_first_response_minutes,
ROUND(AVG(resolution_mins_from_timestamps), 2) AS avg_resolution_minutes,
ROUND(AVG(csat), 2) AS avg_csat FROM support_tickets GROUP BY DATE_FORMAT(opened_at, '%Y-%m');
SELECT * FROM vw_monthly_performance ORDER BY ticket_month;

SELECT priority,COUNT(*) AS total_tickets FROM support_tickets
GROUP BY priority ORDER BY total_tickets DESC;

 
