# Redesign-the-Process-Aurore-s-Refunds
Measure an apparel retailer's refund process from its event log in SQL, draw it as it is in BPMN, find the delay nobody named, and design a to-be process with its gain computed from the same log.

## AS-IS

<img width="2688" height="2208" alt="image" src="https://github.com/user-attachments/assets/308c4353-3b82-40ef-aff7-9fdad7917ceb" />

























The total time inside Aurore for a typical refund: 9.94 days

The step that waits longest: Label_created step

Further insights from interviews not shown on log: 

The refund process can be further sped up by hiring more customer support staff to cope with increased return contact calls.

Another recommendation for refund process speedup is to hire more temporary staff workers i the warehouses to cope with increased volume during peak periods.

Also, changing the payment file inspection schedule from bi-weekly to weekly can lead to more speedy checks and payment refunds via the banks.

## THE DELAY

For refunded returns in 2025, out of a total of 3,317 cases, a further examination of the refund process delay in days shows that the average of the finance leg of the refund in days was bigger at 3.83 days (D1).

In contrast, the average of the inspection leg in days was noticeably smaller at 2.26 days and the share of the time inside Aurore that the finance leg takes was about 62.9.

In contrast to the above witnessed trend, examining the total amount of refunds on a monthly basis all through 2025 revealed a different scenario (D2).

It was revealed that for these same two legs (inspection leg and finance leg), their fortunes changed in January 2025. In other words, out of 281 total refunds recorded in January 2025, the inspection leg of the refund took an average of 4.75 days which was noticeably bigger than the finance leg which took an average of 3.82 days. 

What happened in August?
Examining the curious case of August 2025. In the baseline, refund contacts jumped in August (21.1 a day, against 12.7 in July and 8.2 in September), and nobody could say why (D3). 

The days in August 2025 on which refunds were approved are listed below, with the weekday and the number of approvals.

day	              approvals
2025-07-01	      31
2025-07-08	      65
2025-07-11	      44
2025-07-15	      47
2025-07-18	      41
2025-07-22	      48
2025-07-25	      43
2025-07-29	     37

Compared with July (the default query) and September, 2025, the refund contacts for August 2025 were noticeably higher.  

My discovery notes covering interviews with the selected stakeholders did not explain the abnormality of the August month. I have therefore written down the question for next time, and to whom it would be addressed to: i.e. whoever decides when the payment file runs?

To be fair to the people involved in the interviews and their claims. It can be concluded that the warehouse is right about most of the year ((finance delay days (3.83 days) was bigger than inspection delay days (2.26 days)) but wrong about January where the reverse is the case (inspection delay days (4.75 days) was bigger than finance delay days (3.82 days)).

## TO-BE:

The constraints
My discovery notes should hold two rules that any to-be must respect: a control, finance will not give up, with an amount attached, and a deadline for paying refunds. 

"What I would ask next time": The question I would ask and to whom: who controls refund payments, and are there rules or deadlines on how fast a refund must be paid? 

David Morel, finance controller, reviews every refund over $500 himself, on Thursday afternoons, and it stays: it answers an audit finding. Refunds must be paid within 14 days of the returned item arriving: company terms, written from consumer law, and customers quote it to support.


<img width="4880" height="4024" alt="image" src="https://github.com/user-attachments/assets/864e510c-4874-457d-bd79-f59bdfbc1b2e" />














Shown above is the to-be map

Three lines on what changes, in which lane, and who does the new work: 
An actual control limit of refunds over $500 are sent to the Finance Controller.

A refund deadline of 14 days was also added to the map in the Finance lane.

All other items remained as there were in the as-is map.

The expected gain, as a small table: today, the reference rule, your design if different, for the median, the P90 and the deadline breaches;

In acknowledging the expected gain, before anyone builds anything, last year will be replayed with the new rule. 

To compare designs, everyone first runs one common rule, the reference rule: a refund up to $500 leaves Aurore one day after its inspection, as if it were approved the day it is inspected and paid the next morning; a refund above $500 keeps its 2025 timeline, review included.

what it does not fix: On the same timeframe,  how many refunds would still have taken more than 14 days from the parcel arriving, and what share? Answer is the breaches amounted to about 136 cases. Goal will be to keep these breaches to a minimum.

Under my newly drawn to-be map, the August anomaly would  be corrected: August value will fall in line with the precedent set by the adjacent months of July and September.

Also, the January value will remain the same since its bigger value is anticipated due to it being a peak period month.


## INTERVIEW SCRIPT AND DECISIONS

What decision was this work for, and who had to make it? *
The sponsor, the decision on the table and why it mattered now: "the operations director had to choose how to fix refunds before the peak season, with a budget the CFO would sign".

Who did you talk to, what data did you use, and where did they disagree? *
The stakeholders in one line each, the tables or files you used, and the one place where a person and the data, or two people, said different things.

How did you go about it, and why that way? *
The order you worked in (measure, interview, map, cost) and the choice behind it: why interviews before a workshop, why this process boundary, why these options and not others.

What did you recommend? Give the number it rests on. *
One line a sponsor remembers: "fast-track refunds under 200 dollars: median refund time from 19 days to 6, payback in 7 months".

How do you know it is right? *
What I checked, not what I believe: a claim tested against the data, a requirement traced to its source, an acceptance criterion someone can test, the pessimistic scenario that still pays back.

What would make your recommendation wrong, and how would you find out? *
The assumption that carries the most weight, and the KPI or the date at which you would know: "if fewer than 60% of returns qualify for the fast track, the payback doubles; the dashboard shows it in the first month".

What did you hand to an AI assistant, and what did you check yourself? *
What I delegated (a first draft of the stories, the BPMN from my notes, a sensitivity table) and the part I verified or decided on my own: the source of each requirement, the numbers, the recommendation. Both halves matter.







