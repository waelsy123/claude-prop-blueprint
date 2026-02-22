# PropVerify — Assumption Register

## How to Read This Document

Every assumption is classified by:
- **Risk Level**: How dangerous it is if the assumption is wrong (High / Medium / Low)
- **Testable?**: Whether we can validate this before committing significant resources
- **Validation Method**: How to test it
- **Status**: Untested / Testing / Validated / Invalidated
- **Dependencies**: What parts of the blueprint rely on this assumption

---

## Market Assumptions

| # | Assumption | Risk | Testable? | Validation Method | Status | Dependencies |
|---|---|---|---|---|---|---|
| M1 | The prop firm industry will continue to grow or remain stable over the next 3 years | Medium | No (external) | Monitor industry reports, firm count, challenge volume | Untested | Entire business |
| M2 | Regulatory action against prop firms will increase transparency demand, not kill the industry | Medium | No (external) | Monitor regulatory developments. Design for multiple scenarios. | Untested | Long-term viability |
| M3 | 1-2M English-speaking traders actively research firms before purchasing challenges | Medium | Partially | Keyword research (search volume for "[firm] review"), survey beta users | Untested | Market sizing (SAM) |
| M4 | Traders will pay $10-$20/month for premium prop firm intelligence | High | Yes | Landing page pricing test, beta user survey, premium tier launch with conversion tracking | Untested | Revenue model |
| M5 | The competitive landscape won't be disrupted by a well-funded competitor or an incumbent building this in-house | Low | No (ongoing) | Monitor competitive moves. Build data moat fast. | Untested | Competitive advantage |

## Product Assumptions

| # | Assumption | Risk | Testable? | Validation Method | Status | Dependencies |
|---|---|---|---|---|---|---|
| P1 | Traders will submit payout proofs and account data to a third-party platform | High | Yes | Beta test with 100 users — measure submission rate per active user | Untested | Core data model |
| P2 | A composite scoring methodology can be designed that the trader community trusts as neutral | High | Yes | Publish methodology, measure community feedback (Discord, Reddit, Twitter), survey beta users | Untested | Product value |
| P3 | The data collected from community submissions is sufficient to meaningfully distinguish good firms from bad | High | Yes | Backtest scoring against known outcomes (firms that collapsed vs. thrived). Correlation analysis. | Untested | Score credibility |
| P4 | Screenshots and account statements can be verified reliably enough to prevent widespread fraud | Medium | Yes | Build OCR pipeline, test against known-good and known-fake evidence, measure false positive/negative rates | Untested | Verification integrity |
| P5 | Free tier access drives enough organic traffic to sustain the acquisition funnel without significant paid marketing | Medium | Yes | 90-day SEO experiment — measure organic traffic to firm pages, registration conversion | Untested | Growth model |
| P6 | Bayesian averaging effectively handles small sample sizes without making scores feel arbitrary to users | Medium | Yes | User testing — show scores to beta users, measure comprehension and trust | Untested | Scoring engine |

## Business Model Assumptions

| # | Assumption | Risk | Testable? | Validation Method | Status | Dependencies |
|---|---|---|---|---|---|---|
| B1 | Prop firms will pay $300-$2,000/month for verification badges rather than ignore or attack the platform | High | Yes | Direct outreach to 10 firms during beta. Track response rate, conversion rate, objections. | Untested | B2B revenue |
| B2 | Firm badge revenue can grow without compromising perceived neutrality | Medium | Partially | Community sentiment tracking after badge launches. Structural separation of revenue and scoring. | Untested | Long-term trust |
| B3 | CAC for paid traders can be maintained at $30-$80 through primarily organic channels | Medium | Yes | Track blended CAC monthly during first 12 months | Untested | Unit economics |
| B4 | Premium subscriber churn can be held below 8% monthly (12+ month average retention) | Medium | Yes | Measure after 3 months of premium tier operation | Untested | LTV calculation |
| B5 | Transparent affiliate referrals (clearly labeled, disclosed) will not erode trust | Medium | Yes | A/B test disclosure formats. Monitor community sentiment around affiliate links. | Untested | Revenue diversification |

## Technical Assumptions

| # | Assumption | Risk | Testable? | Validation Method | Status | Dependencies |
|---|---|---|---|---|---|---|
| T1 | A Next.js + PostgreSQL + Supabase stack is sufficient for the platform at launch scale | Low | Yes | Build it. Standard stack for this type of application. | Untested | Technical architecture |
| T2 | OCR services (Google Vision / AWS Textract) can extract trading data from screenshots with >80% accuracy | Medium | Yes | Test with 100+ real trading platform screenshots | Untested | Automated verification |
| T3 | MetaTrader and cTrader screenshots have consistent enough formatting for automated extraction | Medium | Yes | Collect samples from multiple platform versions, test parser | Untested | Evidence processing |
| T4 | The platform can eventually integrate directly with trading platforms via API, eliminating screenshot reliance | Low | No (depends on platform cooperation) | Outreach to MetaQuotes, Spotware (cTrader). Research API availability. | Untested | Long-term verification moat |

## Legal Assumptions

| # | Assumption | Risk | Testable? | Validation Method | Status | Dependencies |
|---|---|---|---|---|---|---|
| L1 | Section 230 protects PropVerify from liability for user-generated reviews in the US | Low | Partially | Legal counsel opinion. Well-established law, but ongoing judicial interpretation. | Untested | Legal protection |
| L2 | The platform won't face a legal challenge severe enough to threaten operations within the first 2 years | High | No | Retain counsel, carry insurance, maintain transparent methodology. Prepare for the scenario. | Untested | Operational continuity |
| L3 | PropVerify's scoring methodology constitutes protected opinion/analysis, not defamation | Medium | Partially | Legal counsel opinion. Precedent is favorable (credit rating agencies, review platforms). | Untested | Core product |
| L4 | GDPR compliance can be achieved with standard practices (privacy policy, consent, data subject rights) without requiring fundamental architecture changes | Low | Yes | GDPR compliance audit during development | Untested | EU market access |
| L5 | Non-transferable reputation points do not trigger securities regulation | Low | Yes | Legal counsel opinion. Clear non-monetary, non-transferable design. | Untested | Incentive system |

## Growth Assumptions

| # | Assumption | Risk | Testable? | Validation Method | Status | Dependencies |
|---|---|---|---|---|---|---|
| G1 | SEO for "[firm name] review" keywords can drive meaningful organic traffic within 6 months | Medium | Yes | Keyword research + 90-day content publishing experiment | Untested | Primary acquisition channel |
| G2 | Trading Discord/Telegram communities will accept PropVerify links as genuinely useful (not spam) | Medium | Yes | Engage in 10 communities for 30 days, measure response and referral traffic | Untested | Community distribution |
| G3 | Mid-tier YouTube creators (50K-200K subs) will partner for honest PropVerify coverage | Medium | Yes | Outreach to 10 creators. Offer data access, not payment (maintains credibility). | Untested | Content distribution |
| G4 | Community data contribution will grow faster than user growth (improving data density per firm) | Medium | Partially | Track contribution rate per active user monthly | Untested | Data flywheel |
| G5 | Backtesting scores against historical firm failures will produce compelling proof points | Medium | Yes | Run backtest with historical data before launch | Untested | Launch trust signal |

---

## Priority Validation Sequence

The following assumptions should be validated first, in order, because they are highest-risk and most foundational:

1. **P1** — Will traders submit evidence? (4-6 weeks, beta test)
2. **P2** — Will the community trust the scoring methodology? (4-6 weeks, publish + feedback)
3. **M4** — Will traders pay for premium intelligence? (6-8 weeks, landing page + beta conversion)
4. **B1** — Will firms pay for verification badges? (6-8 weeks, direct outreach)
5. **P4** — Can screenshots be verified reliably? (4-6 weeks, OCR pipeline testing)

If assumptions 1-3 validate, PropVerify has a viable consumer product. If assumption 4 also validates, the business model has two revenue legs. Assumption 5 determines the technical roadmap for verification depth.
