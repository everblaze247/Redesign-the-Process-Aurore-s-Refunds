WHAT TO FIND
A1. Which steps exist, and how often?
Count the events by step.

Expected columns: step, events (7 rows). Expected first: label_created with 3,726.

SQL QUERY
SELECT step, COUNT(*) AS events FROM return_events GROUP BY step;

OUTPUT
step	                   events
inspected	               3436
label_created          	 3726
on_hold	                 244
parcel_received	         3526
refund_approved	         3317
refund_issued	           3317
refund_refused	         98

A2. Who does which step?
Count the events by team and step. These are your swimlanes.

Expected columns: team, step, events (11 rows).

  SQL QUERY
SELECT team, COUNT(*) AS events FROM return_events GROUP BY team;

OUTPUT
team	                events
customer	            3726
finance	              6634
warehouse_lille	      4177
warehouse_lyon	      3127

A3. How long between one step and the next?
For each pair of consecutive steps on the main path, the time from the first to the second, in days: the number of cases, the average, the median and the 90th percentile. Start with parcel_received to inspected.

Expected columns: cases, avg_days, p50_days, p90_days (one row). Expected for parcel_received to inspected: 3,436 cases, 2.26, 1.1, 4.9.

  SQL QUERY
SELECT COUNT(*) AS cases,
ROUND(AVG(julianday(b.event_at) - julianday(a.event_at)), 2) AS avg_days
FROM return_events a
JOIN return_events b ON b.return_id = a.return_id AND b.step = 'inspected'
WHERE a.step = 'parcel_received';

OUTPUT
cases	           avg_days
3436	            2.26

A4. How many parcels go round the loop?
Some parcels cannot be judged as they arrive: they are put on hold until the customer answers. Count the returns that went on hold, the returns received, and the share.

Expected columns: on_hold, received, on_hold_pct (one row). Expected: 244, 3,526, 6.9.

  SQL QUERY
SELECT COUNT(DISTINCT return_id) AS on_hold FROM return_events WHERE step = 'on_hold';

OUTPUT
on_hold
244

A5. When does finance approve?
Count the refund_approved events by day of the week.

Expected columns: weekday, approvals (2 rows). Expected: Friday 1,670, Tuesday 1,647.

SQL QUERY
SELECT strftime('%w', event_at) AS weekday, COUNT(*) AS approvals
FROM return_events WHERE step = 'refund_approved'
GROUP BY weekday;

OUTPUT
weekday	       approvals
2	              1647
5	              1670
