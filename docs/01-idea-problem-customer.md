# Stages 1–3: Idea, Problem & Customer

*From Idea to MVP – Graduation Project, Istanbul University MIS · Submitted November 2026*

This document covers the first three stages of the project after the pivot from an earlier aviation idea to **Credit Card Early Warning & Limited Review Capacity Optimization**.

## Stage 1 – Idea

Three ideas were explored; the third was selected because it solves a real operational problem with direct financial impact and can be validated with banking professionals.

| # | Idea | Outcome | Reason |
| --- | --- | --- | --- |
| 1 | Effect of macroeconomic fluctuations on bank loan volumes and customer behavior | Rejected | Academic analysis with no direct financial contribution to a bank |
| 2 | Aviation delay-propagation decision support: predicting how small morning delays cascade by aircraft tail number (US DOT open data) and recommending proactive actions | Rejected | Airlines already address this problem; no access to airline staff for field validation |
| 3 | Credit card early warning and limited review capacity optimization | **Selected** | Real operational problem in banks, measurable financial impact (credit losses, provisions, legal costs), and access to banking professionals for validation |

**Selected idea in one sentence:** a transparent decision-support dashboard that tells a bank's monitoring team which delinquent or at-risk card customers to act on first when daily review capacity is limited.

## Stage 2 – Problem

**Problem statement:** Credit monitoring and early collections teams in banks receive more early-warning signals each day than they can review or call. Existing risk scores rank customers by probability of default, not by the value of intervening. As a result, limited capacity is spent on customers who would pay anyway or cannot be recovered, while high-exposure accounts slip into later delinquency buckets.

**Why it matters:**

- Late action pushes accounts into higher delinquency buckets (1–30, 31–60, 61–90, 90+ days), which increases provisions under IFRS 9.
- If restructuring does not happen before 90+ days, legal follow-up, litigation and time costs begin.
- A delayed limit freeze lets the customer draw the remaining limit as cash, increasing exposure.
- The customer's remaining cash may go to other banks first, so recovery rates fall quickly.

**Current workaround:** rule-based matrices of risk score, days past due and balance size; when capacity is full, low-priority files are postponed or sent to automated SMS/IVR channels.

These points were confirmed in field interviews (see [Stage 4 – Field Validation](02-field-validation.md)).

## Stage 3 – Customer

The target customer is the bank team that owns the daily early-warning and contact list for retail credit card customers. Interviews narrowed this from risk modeling units to credit monitoring and early collections teams.

| Role | Who | What they need |
| --- | --- | --- |
| Primary user | Analysts and team leads in Credit Monitoring / Early Collections units | A short daily list of whom to contact first, and through which channel |
| Decision maker (buyer) | Head of Credit Monitoring, Collections or Retail Credit Risk | Lower credit losses, provisions and legal costs with the same headcount |
| Supporting stakeholders | Risk Management (PD models), branch staff who make calls, IT | Scores turned into action; clear rules they can audit |

**Customer profile**

- **Jobs:** detect deterioration early; decide daily whom to call, freeze or restructure; report results to management.
- **Pains:** more signals than staff capacity; static scores that ignore whether intervention will help; bottlenecks at month-end, salary periods and after statement cut-off dates.
- **Gains wanted:** less effort on customers who self-cure; earlier action on high-exposure accounts; transparent rules a manager can adjust.

**Segment hypothesis to test next:** retail banks, participation banks and consumer finance companies whose in-house early-warning tools are less mature than those of the largest banks.

**How the target customer changed:** Risk Modeling units → Credit Monitoring units (Interview 4) → retail card early collections teams, since at least one Credit Monitoring unit does not make customer calls itself (Interview 5).
