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

D1. Which leg is longer over the year?
For refunded returns: the number of cases, the average of each leg in days, and the share of the time inside Aurore that the finance leg takes.

Expected columns: cases, inspection_leg_days, finance_leg_days, finance_share_pct (one row). Expected: 3,317, 2.26, 3.83, 62.9.

  SQL QUERY
SELECT return_id,
MAX(CASE WHEN step = 'parcel_received' THEN event_at END) AS received,
MAX(CASE WHEN step = 'inspected' THEN event_at END) AS inspected,
MAX(CASE WHEN step = 'refund_issued' THEN event_at END) AS issued
FROM return_events
GROUP BY return_id
LIMIT 10;

OUTPUT
return_id	                                   received	                      inspected	                           issued
51054	                                    2025-01-06 07:00:00	         2025-01-08 08:17:43	              2025-01-13 10:07:32
51055	                                        null	                          null	                              null
51058	                                    2025-01-06 07:00:00	         2025-01-10 08:54:20	              2025-01-13 10:25:01
51060	                                    2025-01-03 07:06:21	         2025-01-06 08:16:35	              2025-01-08 09:16:41
51061	                                    2025-01-03 14:32:40	         2025-01-08 08:41:08	              2025-01-13 10:44:22
51062	                                    2025-01-06 07:00:00	         2025-01-08 08:03:06	              2025-01-13 09:01:09
51064	                                    2025-01-06 07:00:00	         2025-01-07 08:49:56	              2025-01-08 09:24:56
51065	                                    2025-01-06 07:00:00	         2025-01-14 12:28:22	              2025-01-20 10:02:38
51066	                                    2025-01-03 14:10:56	         2025-01-10 08:02:49	              2025-01-13 10:00:14
51069	                                    2025-01-06 07:33:35	         2025-01-20 08:00:00	              2025-01-22 09:12:11

D2. Is it the same all year?
The same two legs, by month of the parcel arriving.

Expected columns: month, refunds, inspection_leg_days, finance_leg_days (12 rows). Expected for January: 281 refunds, 4.75 and 3.82.

  SQL QUERY
SELECT substr(event_at, 1, 7) AS month, COUNT(*) AS parcels
FROM return_events WHERE step = 'parcel_received'
GROUP BY month ORDER BY month;

OUTPUT
month	                             parcels
2025-01	                           287
2025-02	                           224
2025-03	                           263
2025-04	                           264
2025-05	                           218
2025-06	                           233
2025-07	                           374
2025-08	                           274
2025-09	                           266
2025-10	                           237
2025-11	                           276
2025-12	                           610

D3. What happened in August?
In the baseline, refund contacts jumped in August (21.1 a day, against 12.7 in July and 8.2 in September), and nobody could say why. List the days in August 2025 on which refunds were approved, with the weekday and the number of approvals.

Expected columns: day, weekday, approvals (4 rows).

  SQL QUERY
SELECT substr(event_at, 1, 10) AS day, COUNT(*) AS approvals
FROM return_events WHERE step = 'refund_approved' AND substr(event_at, 1, 7) = '2025-07'
GROUP BY day ORDER BY day;

OUTPUT
day	                          approvals
2025-07-01	                     31
2025-07-08	                     65
2025-07-11	                     44
2025-07-15	                     47
2025-07-18	                     41
2025-07-22	                     48
2025-07-25	                     43
2025-07-29	                     37

T1. Refund time under the reference rule
Post refunds of 2025 (the five spellings, one return per order, as in the baseline): the median and the 90th percentile from the parcel arriving to the refund, under the reference rule.

Expected columns: p50_days, p90_days (one row). Expected: 2.2 and 6.3, against 5.8 and 10.0 today.

  SQL QUERY
WITH r AS (
SELECT * FROM returns
WHERE id IN (SELECT MIN(id) FROM returns GROUP BY order_id)
AND channel = 'post' AND LOWER(status) IN ('refunded', 'refund_done', 'refund done')
), i AS (
SELECT return_id, MAX(event_at) AS inspected_at FROM return_events WHERE step = 'inspected' GROUP BY return_id
)
SELECT r.id, r.refund_amount, r.received_at, i.inspected_at, r.refunded_at
FROM r JOIN i ON i.return_id = r.id
LIMIT 10;

OUTPUT
id	           refund_amount	         received_at	       inspected_at	         refunded_at
51054	           113.63	             2025-01-06 07:00:00	 2025-01-08 08:17:43	 2025-01-13 10:07:32
51058	            61.33	             2025-01-06 07:00:00	 2025-01-10 08:54:20	 2025-01-13 10:25:01
51060	            89.84	             2025-01-03 07:06:21	 2025-01-06 08:16:35	 2025-01-08 09:16:41
51061	            112.8	             2025-01-03 14:32:40	 2025-01-08 08:41:08	 2025-01-13 10:44:22
51062	            68.98	             2025-01-06 07:00:00	 2025-01-08 08:03:06	 2025-01-13 09:01:09
51064	            74.78	             2025-01-06 07:00:00	 2025-01-07 08:49:56	 2025-01-08 09:24:56
51065	            38.89	             2025-01-06 07:00:00	 2025-01-14 12:28:22	 2025-01-20 10:02:38
51066	            66.07	             2025-01-03 14:10:56	 2025-01-10 08:02:49	 2025-01-13 10:00:14
51069	            56.41	             2025-01-06 07:33:35	 2025-01-20 08:00:00	 2025-01-22 09:12:11
51078	            82.67	             2025-01-07 14:11:09	 2025-01-13 12:50:26	 2025-01-20 10:04:23

T2. The deadline under the reference rule
On the same t: how many refunds would still have taken more than 14 days from the parcel arriving, and what share.

Expected columns: breaches, breach_pct (one row). Expected: 54 and 1.6%, against 136 and 4.1% today.

  SQL QUERY
WITH r AS (
SELECT * FROM returns
WHERE id IN (SELECT MIN(id) FROM returns GROUP BY order_id)
AND channel = 'post' AND LOWER(status) IN ('refunded', 'refund_done', 'refund done')
)
SELECT SUM(julianday(refunded_at) - julianday(received_at) > 14) AS breaches FROM r;

OUTPUT
breaches
136





