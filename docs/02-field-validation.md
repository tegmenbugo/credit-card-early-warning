# Stage 4: Field Validation

*From Idea to MVP – Graduation Project, Istanbul University MIS · Submitted November 2026*

Seven written interviews with practitioners in banking, credit risk, fintech, internal audit and insurance recovery confirmed the problem and changed the target user. **All participants are anonymized:** no names, banks or companies are shared in this public repository.

## Interview summary

| # | Participant role | Type | Problem experienced? | Frequency | Pain |
| --- | --- | --- | --- | --- | --- |
| 1 | Risk analyst, public financial institution | Expert view (indirect) | Yes | Daily | Medium |
| 2 | Product & fraud operations, fintech | Expert view | Yes | Frequently | High |
| 3 | Credit risk analytics, participation bank | Expert view | Yes | Daily | High |
| 4 | Credit risk analyst, participation bank | Expert view + referral to target user | Pointed to the real user | Daily | High |
| 5 | Early warning analyst (credit monitoring), participation bank | **Direct user** | Partly | Ongoing | High |
| 6 | Data analytics internal auditor, private bank | Expert view | Yes | Regularly (month-end, salary periods, after statement cut-off) | High |
| 7 | Pre-legal recovery specialist, insurance company | Expert view (adjacent industry) | Yes | Weekly | Not rated |

## Key findings

| # | Current practice | Key insight |
| --- | --- | --- |
| 1 | Days past due, limit utilization, minimum-payment behavior and PD scoring | PD outputs should be weighted by exposure when ranking accounts; class imbalance and data quality are the main modeling risks; late intervention moves accounts into higher delinquency buckets and raises provisions. |
| 2 | Prioritization by days past due, debt amount and payment history; low-priority cases postponed when capacity is full | "Identifying a risky customer and deciding whom to intervene with first are two different things." Risk scores are not sufficiently turned into operational action. |
| 3 | Early warning by delinquency buckets (1–30, 31–60, 61–90 days); income and repayment-capacity analysis | Headcount is a critical capacity factor that varies by institution. Without restructuring before 90+ days, litigation and legal collection costs begin. |
| 4 | Risk unit files cases; operational early-warning follow-up is run by Credit Monitoring | Daily operational follow-up belongs to Credit Monitoring units, not Risk Modeling. |
| 5 | Root-cause investigation with branch information, payment performance and market intelligence; collateral is key | The unit's aim is to detect deterioration before it materializes; customer calls are handled by branches. |
| 6 | Matrix of behavioral score, days past due and balance; triggers such as limit utilization above 85%, rising cash advances and weakening minimum payments; self-cure customers routed to SMS/IVR | Static scores cannot capture sensitivity to intervention, so effort is wasted on customers who would pay anyway and on accounts that will not pay regardless. A delayed limit freeze lets customers draw the remaining limit as cash, increasing exposure. |
| 7 | Portfolio-level redirection; meetings held when files are postponed | The same capacity problem exists outside banking and is handled ad hoc, without a systematic prioritization tool. |

## What we learned and what changed

| Topic | Initial assumption | Field finding | What changed |
| --- | --- | --- | --- |
| Target user | Risk Management / Risk Modeling units | Daily follow-up is run by Credit Monitoring units (Interview 4) | End user narrowed to Credit Monitoring units |
| Missing income data | Delinquency, utilization and balance are enough | Utilization is assessed together with income and repayment capacity (Interview 3) | Reported as a dataset limitation; alternatives reviewed in MVP Design |
| Risk ranking vs. intervention priority | Ranking by PD × balance decides whom to contact first | Static PD cannot separate self-cure customers from lost causes (Interviews 2, 6) | Added an SMS/IVR group so staff calls go where action can change the outcome |
| Limit freeze timing | Late action mainly raises provisions | Delayed freezes increase exposure; remaining cash may go to other lenders first (Interviews 5, 6) | Unused-limit flag added to the dashboard |
| Scope of Credit Monitoring | Credit Monitoring runs the call process | At least one Credit Monitoring unit does not call customers; branches do (Interview 5) | Next interviews target retail card early collections teams |
| Beyond banking | The problem is bank-specific | An insurance recovery team postpones files weekly (Interview 7) | Insurance recovery noted as a possible adjacent segment; MVP stays on bank credit cards |

## Method

Questions focused on current practice, not on the proposed product: how accounts are prioritized today, what happens when capacity is full, the biggest gap in current scoring, and the cost of late intervention.
