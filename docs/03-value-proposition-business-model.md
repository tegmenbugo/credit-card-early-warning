# Stage 5: Value Proposition & Business Model Canvas

*From Idea to MVP – Graduation Project, Istanbul University MIS · Submitted November 2026*

## Value proposition

> For **credit monitoring and early collections teams** that can review only part of their daily early-warning list, our product is a **transparent decision-support dashboard** that shows **whom to contact first, through which channel, and how much exposure that protects**. Unlike static risk scores that rank customers only by probability of default, it focuses limited staff time on accounts where action changes the outcome.

This statement was updated after seven field interviews ([Stage 4 – Field Validation](02-field-validation.md)). The biggest change: the product no longer ranks only by PD × Balance; it also separates customers likely to self-cure (low-cost automated channels) from high-exposure accounts that need a person.

## Value Proposition Canvas

Each customer pain is matched to a product feature and to the interview that revealed it.

| Customer pain or gain                                                         | How the product addresses it                                                                                                             | Evidence              |
|-------------------------------------------------------------------------------|------------------------------------------------------------------------------------------------------------------------------------------|-----------------------|
| More early-warning signals than staff can review                              | Daily list capped at the team's capacity (e.g. 200 files), ranked by expected exposure protected                                         | Interviews 2, 3, 6, 7 |
| Static PD scores ignore whether intervention will help                        | Intervention-sensitivity layer: likely self-cure, low-balance accounts routed to SMS/IVR; staff time reserved for high-exposure accounts | Interviews 2, 6       |
| Delayed limit freeze lets customers draw remaining limit as cash              | Limit-freeze alert for accounts with high unused limit and rising utilization                                                            | Interview 6           |
| Late action leads to higher delinquency buckets, provisions and legal costs   | Early flags at 1–30 days past due, before 90+ day administrative follow-up                                                               | Interviews 1, 3       |
| Capacity bottlenecks at month-end, salary periods and after statement cut-off | What-if capacity simulator: change daily capacity and see protected exposure                                                             | Interviews 3, 6, 7    |
| Managers want rules they can understand and adjust                            | Transparent formula and adjustable parameters instead of a black box                                                                     | Interviews 1, 2       |

**Customer jobs:** detect deterioration early · decide daily whom to call, freeze or restructure · report results to management.

**Gains wanted:** less effort wasted on customers who would pay anyway · earlier action on high-exposure accounts · a clear link between risk scores and daily actions.

## Business Model Canvas

The model assumes a B2B software product sold to banks and consumer finance companies; revenue and pricing are hypotheses still to be tested.

| Building block         | Content                                                                                                                                                                                                                                                            |
|------------------------|--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| Customer segments      | Retail credit monitoring and early collections units in Turkish banks; participation banks and consumer finance companies with less mature in-house tools (hypothesis); adjacent segment for later: insurance subrogation / pre-legal recovery teams (Interview 7) |
| Value propositions     | Capacity-aware daily contact list · channel routing (staff call vs. SMS/IVR) · limit-freeze alerts · what-if capacity simulator · transparent, adjustable rules                                                                                                    |
| Channels               | Pilot through the advisor's banking network and university alumni · LinkedIn outreach to credit monitoring staff · banking and fintech events                                                                                                                      |
| Customer relationships | Co-designed pilot with one team · parameter workshops with team leads · ongoing support after go-live                                                                                                                                                              |
| Revenue streams        | Annual license per institution or per user · paid pilot · setup and integration services                                                                                                                                                                           |
| Key resources          | Prioritization logic and data pipeline (SQL, Python) · dashboard (Tableau) · domain knowledge from field interviews                                                                                                                                                |
| Key activities         | Data integration and cleaning · model calibration (class imbalance, self-cure segment) · dashboard maintenance · user validation                                                                                                                                   |
| Key partners           | Banks' risk and IT units (data access) · BI platform vendors · SMS/IVR providers                                                                                                                                                                                   |
| Cost structure         | Development · BI licenses and hosting · integration effort · data security and KVKK compliance                                                                                                                                                                     |

## Competition and differentiation

Large banks already use behavioral scores and commercial collections software; FICO was named in Interview 6 as an established vendor. The product does not try to replace these models. It adds the decision layer between a risk score and a daily action.

- **Focus on action, not prediction:** ranks by exposure that action can protect, not by default probability alone.

- **Transparent and adjustable:** managers can see and change the rules (capacity, thresholds, channel cut-offs).

- **Lightweight:** built on common tools (SQL, Python, Tableau), suited to institutions without large in-house analytics teams.

## Key assumptions still to test

- [ ] Who owns the daily contact list for unsecured credit cards: credit monitoring, early collections or branches?

- [ ] Would smaller banks and consumer finance companies pay for this, and in what pricing model?

- [ ] How large is the effect of each action (call, SMS, limit freeze, restructuring)? Ranges will be collected from practitioners and used as adjustable parameters.

- [ ] Can the missing income variable in the UCI dataset be addressed with an alternative dataset in the MVP Design stage?

- [ ] Does the same capacity problem in insurance recovery teams (Interview 7) justify a later version for that segment?
