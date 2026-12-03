# Stage 6: Solution Concept

*From Idea to MVP – Graduation Project, Istanbul University MIS · Submitted December 2026*

## The solution in one sentence

> A transparent decision-support dashboard that tells a bank's credit monitoring team **whom to call first, whom to send an SMS, and how much money at risk that covers**, within the team's daily capacity.

The simplest solution to the validated problem is not a better risk model. It is a **capacity-aware daily list** that ranks customers by the money they put at risk (probability of default × outstanding balance), not by risk alone. Every other feature supports this list.

## How it works

The solution turns raw customer data into a ranked daily list in five steps.

1. **Prepare the data (SQL):** load customer records and build the signals bankers described: days past due bucket, limit utilization, unused limit, months delinquent in the last six, and payment ratio.
2. **Estimate probability of default (Python):** a simple, explainable logistic regression gives each customer a PD between 0 and 1.
3. **Calculate money at risk:** PD × current outstanding balance.
4. **Assign action groups:** rank customers by money at risk and fill the team's capacity from the top.
5. **Show it in a dashboard (Tableau):** the team lead sees today's lists and can change capacity and group thresholds.

| Group | Who | Action |
| --- | --- | --- |
| **Call** | Highest money at risk, up to the team's capacity | A staff member calls the customer (reminder, restructuring offer, limit review) |
| **SMS / IVR** | Low balance and good payment history: likely to pay on their own | Automated reminder; no staff time used |
| **Monitor** | Low risk | No action this cycle; re-scored next month |

Each customer on the Call list shows a short reason, for example "no minimum payment for 2 months, 95% of limit used", so the team can trust and explain the ranking.

## Alternatives considered

A Tableau dashboard was chosen because it is the simplest option that managers can use without training and that can be tested with practitioners by sharing a link.

| Option | Strengths | Weaknesses | Decision |
| --- | --- | --- | --- |
| Excel tool with formulas | Familiar to every banker; easy to build | Hard to show capacity scenarios clearly; slow with 30,000 rows; easy to break | Rejected |
| **Tableau dashboard** | Visual, interactive (capacity slider); free to share via Tableau Public; standard tool in bank analytics teams | Logic must be prepared upstream in SQL and Python | **Selected** |
| Web application | Fully customizable; could connect to live systems | Far more development time; not needed to prove the concept | Rejected for the MVP |

## Scope

The MVP focuses only on the daily prioritization decision; everything else is deliberately left out.

**In scope**

- Probability of default for each customer
- Ranking by money at risk (PD × balance)
- Call / SMS / Monitor groups within a chosen daily capacity
- Capacity what-if: change daily capacity and see the money at risk covered
- Unused-limit flag as a simple warning for limit review
- Back-test against the bank's current ranking method

**Out of scope (deliberately)**

- Real-time integration with bank systems
- Measuring the causal effect of a call (uplift modeling): no public data records who was called
- Income data (not available in the dataset)
- Insurance recovery segment
- A custom web application

## Key design decisions

| Topic | Decision | Reason |
| --- | --- | --- |
| Dataset | UCI "Default of Credit Card Clients" (30,000 customers) | Single table, credit card specific, with a ready default label; the simplest fit. Missing income is reported as a limitation. |
| Excluded attributes | Sex, marital status, education and age are not used | Fairness; payment behavior carries the predictive signal |
| Exposure | Latest statement balance (`BILL_AMT1`); negative balances set to 0 | It already includes debt carried over from earlier months; adding six months would double-count |
| Capacity | Daily capacity × 22 working days | The dataset is a one-month snapshot, so the daily figure is converted to the month's reachable customers |
| Model | Logistic regression with class weighting | Simple, explainable, standard in banking; handles the low share of defaults (class imbalance) |
| Tools | Oracle (SQL), Python (pandas, scikit-learn), Tableau Public, GitHub | Common tools in bank analytics teams |

## How success will be measured

Success is measured in money, in three steps: one measured from data, one based on published evidence, and one scaled to a realistic portfolio.

1. **Measured (back-test):** on 6,000 test customers the model has not seen, both methods select the same number of customers. The bank's current method ranks by days past due, then balance; ours ranks by money at risk. We compare the share of later-defaulted balance each list captures.
2. **Assumed call effectiveness:** only part of the customers called will pay. FICO reports that 3–7% of collection calls end in a payment or a promise to pay, and a Journal of Finance study shows that speaking with a bank agent significantly increases the chance of resolving a delinquency. A low, mid and high scenario will be used.
3. **Scaled to a Turkish card portfolio:** because the dataset is from Taiwan, results are applied as percentages to an example portfolio (for example 1 billion TL), giving a range of extra collections per year in TL, with the euro equivalent shown alongside for international readers.

The call-effectiveness range will also be checked with bankers during User Testing (Stage 9), so the final figure rests on field evidence, not only on published sources.

## Link to field interviews

Every feature traces back to what practitioners said in [Stage 4 – Field Validation](02-field-validation.md).

| Feature | Field finding | Interview |
| --- | --- | --- |
| Ranking by money at risk, not PD alone | PD results should be weighted by exposure | 1 |
| A list that turns scores into actions | Risk scores are not turned into operational action | 2 |
| Capacity slider | Headcount differs by institution; bottlenecks recur at month-end and salary periods; files are postponed weekly | 3, 6, 7 |
| Credit monitoring team as the user | Daily follow-up is run by Credit Monitoring, not Risk Modeling | 4, 5 |
| SMS / IVR group | Self-cure customers are routed to automated channels; calling them wastes effort | 6 |
| Unused-limit flag | A delayed limit freeze lets customers draw the rest of the limit as cash | 6 |
| Class-weighted model | Class imbalance is the main technical risk in default models | 1 |

## Next steps

- **Stage 7 – MVP Design (by 30 Dec 2026):** dashboard screen design and data preparation in Oracle.
- **Stage 8 – MVP Build (by 30 Jan 2027):** model, back-test and Tableau dashboard.
- **Stage 9 – User Testing (Feb 2027):** test the dashboard with credit monitoring practitioners and confirm the call-effectiveness range.

## Sources

- [UCI Machine Learning Repository – Default of Credit Card Clients](https://archive.ics.uci.edu/dataset/350/default+of+credit+card+clients)
- [FICO – Digital-First Collections Doesn't Mean Dropping the Dialler](https://marketplace.fico.com/blogs/digital-first-collections-doesn-t-mean-dropping-dialler)
- [Laudenbach et al., "Personal Communication in an Automated World: Evidence from Loan Repayments", The Journal of Finance, 2025](https://ideas.repec.org/a/bla/jfinan/v80y2025i1p515-559.html)
