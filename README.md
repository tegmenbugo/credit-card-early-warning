# Credit Card Early Warning & Limited Review Capacity Optimization

A decision-support tool that helps bank early collections teams prioritize which customers to contact first, maximizing recovered exposure within limited staff capacity.

**Graduation Project** — Management Information Systems (English), Istanbul University
**Course:** *From Idea to MVP* (Sept 2026 – Mar 2027)

![Status](https://img.shields.io/badge/status-solution%20concept%20complete-blue)
![SQL](https://img.shields.io/badge/SQL-planned-lightgrey)
![Python](https://img.shields.io/badge/Python-planned-lightgrey)
![Tableau](https://img.shields.io/badge/Tableau-planned-lightgrey)

### At a Glance

- **Problem:** Early collections teams receive more warning signals than they can act on. Existing risk scores rank by probability of default, not by the value of intervening — so effort is wasted on customers who would pay anyway or cannot be recovered.
- **Approach:** A transparent dashboard that ranks accounts by expected exposure protected (PD × exposure), routes low-risk cases to automated channels, and flags accounts for proactive limit freezes.
- **Status:** Solution concept complete (Stages 1–6). MVP design is next (Dec 2026). No code, model, or dashboard exists yet.

---

## Project Documents

| Stage | Document | Summary |
|---|---|---|
| 1–3 | [Idea, Problem & Customer](docs/01-idea-problem-customer.md) | Why this idea was chosen, the problem it solves, and who the target customer is. |
| 4 | [Field Validation (7 anonymized interviews)](docs/02-field-validation.md) | What seven practitioners confirmed and how it changed the target user. |
| 5 | [Value Proposition & Business Model Canvas](docs/03-value-proposition-business-model.md) | How each validated pain maps to a feature, and the planned B2B business model. |
| 6 | [Solution Concept](docs/04-solution-concept.md) | A capacity-aware daily list ranked by money at risk, delivered as a Tableau dashboard. |

---

## The Problem

Credit monitoring and early collections teams in banks receive more early-warning signals every day than they can review or call. Existing risk scores rank customers by **probability of default (PD)**, not by the **value of intervening**.

As a result, limited staff time goes to customers who would **pay anyway** (self-cure) or **cannot be recovered regardless**, while high-exposure accounts slip into later delinquency buckets (1–30 → 31–60 → 61–90 → 90+ days).

A delayed **limit freeze** lets customers draw the remaining credit limit as cash, increasing **exposure at default (EAD)**. This drives up credit losses, IFRS 9 provisions, and legal costs.

---

## Field Validation

> All findings are anonymized. No individuals, banks, or companies are identified.

**7 interviews** were conducted with professionals across banking, credit risk, fintech, internal audit, and insurance recovery.

### Key Findings

1. **The real user is the Credit Monitoring / Early Collections team**, not the risk-modeling department.
2. **Static PD scores are insufficient** — they cannot distinguish customers who will self-cure from those who will not pay regardless, so effort is wasted on both groups.
3. **Delayed limit freezes increase exposure** — customers can draw remaining credit as cash advances before the freeze takes effect, raising EAD.
4. **Capacity bottlenecks are cyclical** — they recur at month-end, salary periods, and after statement cut-off dates.
5. **The same capacity problem exists in insurance recovery teams**, where it is currently handled on an ad-hoc basis.

---

## Planned Solution

> Everything described below is planned, not built.
> The solution concept is complete ([Stage 6](docs/04-solution-concept.md)); MVP design starts December 2026.

The core of the solution is a **capacity-aware daily list** that ranks customers by the money they put at risk — **probability of default × outstanding balance** — not by risk alone. Every other feature supports this list.

### Features

| Feature | Description |
|---|---|
| Daily action list | Customers ranked by money at risk (PD × balance) and split into **Call**, **SMS / IVR** and **Monitor** groups, filling the team's daily capacity from the top. |
| Reason codes | Each customer on the Call list shows a short reason (e.g. "no minimum payment for 2 months, 95% of limit used") so the team can trust and explain the ranking. |
| Capacity what-if | Change the daily capacity and see how much money at risk the list covers. |
| Unused-limit flag | A simple warning for accounts with a high unused limit, as a prompt for limit review. |
| Back-test | Compares our ranking with the bank's current method (days past due, then balance) on 6,000 unseen customers. |

### Action Groups

| Group | Who | Action |
|---|---|---|
| Call | Highest money at risk, up to the team's capacity | A staff member calls the customer (reminder, restructuring offer, limit review) |
| SMS / IVR | Low balance and good payment history: likely to pay on their own | Automated reminder; no staff time used |
| Monitor | Low risk | No action this cycle; re-scored next month |

### Pipeline

```mermaid
flowchart LR
    A["Raw Data\n(UCI Dataset)"] --> B["SQL\nCleaning &\nFeature Tables"]
    B --> C["Python\nPD Model\n(Logistic Regression,\nClass Weighting)"]
    C --> D["Money at Risk\nPD × Balance"]
    D --> E["Action Groups\nCall / SMS / Monitor\nUnder Daily Capacity"]
    E --> F["Tableau Public\nDashboard"]
```

### How It Differs from Traditional Approaches

| Dimension | Traditional Approach | Planned Approach |
|---|---|---|
| Ranking basis | Days past due, then balance; or PD alone | Money at risk (PD × outstanding balance) |
| Capacity | Low-priority files postponed when the team is full | List built to fit the team's daily capacity |
| Channel | Manual calls for all flagged accounts | Staff calls for the highest money at risk; SMS/IVR for likely self-cure |
| Limit action | Reactive freeze after delinquency | Unused-limit flag prompts an earlier limit review |
| Transparency | Black-box scoring | Explainable model with a short reason for every call |

### Out of Scope for the MVP

Real-time integration with bank systems · measuring the causal effect of a call (uplift modeling) · income data · the insurance recovery segment · a custom web application.

---

## Data

| Dataset | Description |
|---|---|
| **Primary:** [UCI — Default of Credit Card Clients](https://archive.ics.uci.edu/dataset/350/default+of+credit+card+clients) | 30,000 customers (Taiwan). Includes payment history, bill amounts, credit limit, and demographic attributes. Selected in Stage 6 as the simplest single-table fit; the missing income variable is reported as a limitation. |

**Fairness note:** Sensitive attributes (SEX, MARRIAGE, EDUCATION, AGE) are excluded from the model and prioritization; payment behavior carries the predictive signal.

**Privacy note:** Only publicly available datasets are used. No real bank customer data is involved in this project.

---

## Tech Stack (Planned)

| Tool | Used for |
|---|---|
| SQL (Oracle) | Data cleaning, feature engineering, aggregation |
| Python (pandas, scikit-learn) | PD modeling, class-imbalance handling, prioritization logic |
| Tableau Public | Interactive dashboard and visualizations |
| Git / GitHub | Version control and project documentation |

---

## Planned Repository Structure

> `docs/` already exists. The other folders are planned and will be created as development begins.

```
credit-card-early-warning/
├── data/           # Raw and processed datasets
├── sql/            # Cleaning, feature engineering and aggregation queries
├── notebooks/      # Exploratory analysis and model development
├── outputs/        # Model outputs and prioritized contact lists (CSV)
├── dashboard/      # Tableau workbook and dashboard assets
└── docs/           # Project documentation and reports (✅ created)
```

---

## Roadmap

- [x] Idea, Problem & Customer — Oct 2026
- [x] Field Validation (7 interviews) — Nov 2026
- [x] Value Proposition & Business Model Canvas — Nov 2026
- [x] Solution Concept — Dec 2026
- [ ] MVP Design — Dec 2026
- [ ] MVP Build: SQL + Python + Tableau — Jan 2027
- [ ] User Testing with practitioners — Feb 2027
- [ ] Final Pitch — Mar 2027

---

## Author & Acknowledgements

**Battal Buğra Karataş** — [LinkedIn](https://www.linkedin.com/in/battalbugrakaratas/)

**Advisor:** Assoc. Prof. Dr. Gökhan Övenç

Thanks to the anonymous banking, credit risk, fintech, audit, and insurance recovery professionals who generously shared their time and insights during the field validation interviews.

---

## Disclaimer

This is an academic graduation project using only publicly available datasets. It is not affiliated with or endorsed by any bank, financial institution, or company. All field validation interviews are fully anonymized.

---

## License

TBD

---

<sub>Istanbul University · Management Information Systems · 2026–2027</sub>
