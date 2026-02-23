# Phase 1 Output: Vision & Problem Framing — Consolidated

**Status**: Final (all agents converged)
**Deliverables**:
- `deliverables/problem-and-value-prop.md` (Product Lead, v2.0)
- `deliverables/domain-analysis.md` (Domain Expert, v2.0)
- `deliverables/market-sizing.md` (Data Analyst, v2.0)
- `deliverables/user-personas.md` (UX Designer, v2.0)
- `debate-log.md` (challenge/revision record)

---

## 1. What PropVerify Is

PropVerify is a neutral trust and intelligence platform for the funded trader industry. It is NOT a prop firm. It is the infrastructure layer that helps traders make informed decisions about which prop firms to trust with their money and effort.

**Core positioning**: "Sell shovels in a gold rush" — but with acknowledged limits. If the gold rush ends (industry contraction), the shovel business contracts proportionally. This is a Medium risk with a Plan B (adjacent market expansion to retail brokerage comparison, signal provider verification, trading education reviews).

## 2. The Problem

The funded prop trading industry has grown to $12-20B globally with 300-400 firms, but traders face severe information asymmetry:

- **Every information source is compromised**: Affiliate blogs rank firms by commission rate. Trustpilot reviews are gamed. YouTube reviews are sponsored. Discord communities are fragmented and anecdotal.
- **The cost is real**: Approximately 10% of annual challenge fee spending (~$200-500M) goes to firms that ultimately fail to honor payouts. Individual serious traders lose $600-$3,000/year on challenges; choosing the wrong firm wastes both money and weeks of disciplined trading.
- **The stakes are high enough to justify a dedicated solution**: Unlike restaurant reviews ($30 bad meal), prop firm decisions cost $200-$600 per attempt. Traders are desperate for trustworthy information but have nowhere to find it.

## 3. The Market

| Metric | Converged Estimate | Confidence |
|---|---|---|
| **TAM** (annual participants) | 2-4M unique individuals globally | Medium |
| **SAM — Base** (would use a free tool) | 800K-1M | Medium |
| **SAM — Bear** (would pay or contribute data) | 200K-400K | Medium-Low |
| **Quarterly active** (in evaluation mode) | 200K-400K | Medium |
| **Industry revenue** | $1.4-5B in challenge fees annually | Medium |
| **Firm count** | 300-400 active (down from 400-500 pre-2024) | High |
| **Key geography** | Nigeria/India/SE Asia (fastest growing), US/UK/UAE (highest spend) | High |

**Critical insight**: 98% of funded traders churn within 6 months. This means PropVerify must capture value in months 1-2 or lose the user. The high churn rate also means ~80-90% of the TAM is perpetually in "evaluating" mode — a constant stream of potential users.

## 4. Target Users (Behavioral Segmentation)

### Evaluators (~70% of users) — Acquisition segment
- **Newcomers (Jessica)**: Researching first challenge, paralyzed by 300+ options, needs structured comparison
- **Burned Veterans (Kofi)**: Lost money to a bad firm, deeply skeptical, needs hard verification proof, disproportionately from emerging markets

### Monitors (~30% of users) — Revenue segment
- **Scaling Professionals (Marcus)**: Funded with multiple firms, needs ongoing intelligence and early warning signals, highest willingness to pay

**Business model implication**: Jessica is traffic, not a recurring user. The business must be viable on the Monitor segment alone. Evaluators drive SEO traffic and B2B value ("X traders use PropVerify") but not subscription revenue.

## 5. The Product — Day One vs. Day Two

| | Day One (Launch) | Day Two (6-12 months post-launch) |
|---|---|---|
| **Core feature** | Standardized rule comparison engine | Verified payout tracking + monitoring dashboard |
| **Data source** | Public firm rules, normalized into standardized taxonomy | API-based verification + trader-submitted evidence |
| **Firm cooperation required?** | No | Partially (earned through consumer demand) |
| **Cold start problem?** | No — rules are publicly available | Yes — requires ~600 verified payouts across top 20 firms |
| **Primary persona served** | Jessica (comparison) + Kofi (rule clarity) | Kofi (verification) + Marcus (monitoring) |

**The rule comparison engine is the launch wedge. Verified payout data is the moat built over time.**

## 6. Revenue Model

### B2C (Trader Subscriptions)
- Free / $9.99 Pro / $24.99 Elite per month
- Effective blended conversion: ~5-6% (not 10%) due to Evaluator/Monitor split
- Only Monitors (~30% of users) convert to paid at meaningful rates

### B2B (Prop Firm Services) — Critical Path
- Firm Analytics Dashboard: $2K-$10K/year
- Verification Process: $5K-$25K/year
- Enhanced Listing: $1K-$5K/year
- **Conflict-of-interest safeguards**: Verification is earned not purchased; trust scores algorithmically independent of payment; paid features clearly labeled; methodology published

### Revenue Projections

| Scenario | Year 1 | Year 3 | Scale |
|---|---|---|---|
| Bear | $190K | $2.5M | Lifestyle |
| Base | $480K | $5.6M | Venture-relevant |
| Aggressive | $1.4M | $16M | Venture-scale |

**B2B revenue is the swing variable**: difference between 30 and 120 paying firms = $5.1M in Year 3.

## 7. Competitive Landscape

| Competitor | Threat Level | Key Concern |
|---|---|---|
| **PropFirmMatch** | HIGH | 6,000+ reviews, strong SEO, could add verification in months |
| **TheTrustedProp** | HIGH | Already has trust badges and "neutral" positioning |
| **Payout Junction** | MEDIUM | Direct overlap with payout tracking feature |
| **VeritasChain (VCP)** | MEDIUM (long-term) | Technically impressive but pre-revenue, pre-adoption |
| **FTMO (self-verification)** | MEDIUM | OANDA acquisition enables regulated, transparent trading records |
| **Regulators** | LOW-MEDIUM (long-term) | Mandatory transparency could make PropVerify less necessary |

**Competitive window**: 6-18 months before incumbents add verification features.
**Regulatory window**: 18-36 months before mandatory transparency requirements.

## 8. Timing Assessment

**The window is open but closing.** PropVerify has roughly 6-18 months of competitive advantage. The race is against incumbents (PropFirmMatch, TheTrustedProp), not regulators. Speed to market with the Day One product (rule comparison engine) matters more than building the perfect verification system.

## 9. Top Risks and Assumptions

### #1 Risk: Revenue Model
PropVerify forfeits affiliate commissions — the only proven revenue model in this space. B2B badges + B2C subscriptions are unproven. **Validate before building.**

### Critical Assumptions (High Risk)

| # | Assumption | Test |
|---|---|---|
| A1 | Traders will submit payout verification data | Landing page CTA, measure 5%+ submission rate |
| A2 | Day One product works on public data alone | Build rule engine for 50 firms, validate with 50 traders |
| A6 | PropVerify won't be classified as a financial rating agency | Legal review (Phase 3) |
| A11 | Users will trust a platform that also sells to firms it rates | User research with 20 traders |
| A12 | Can accumulate ~600 verified payouts before public launch | Pre-launch data collection campaign |

### Medium Risks
- Industry contraction shrinks TAM proportionally (A9)
- API-based verification limited to certain platforms (A10)
- 12-18 month competitive window may not be sufficient (A13)
- Community data may not scale without quality degradation (A7)

## 10. Decisions Made in Phase 1

1. Behavioral segmentation (Evaluators vs. Monitors) over demographic segmentation
2. Day One product is the rule comparison engine (no firm cooperation needed)
3. Day Two product adds verified payout data (requires community data flywheel)
4. B2B revenue model requires architectural separation from trust scoring
5. Emerging markets (Nigeria, India) are core audience, not afterthought — mobile-first, low-bandwidth design
6. "Sell shovels" positioning accepted with Medium risk rating and adjacent market contingency
7. VeritasChain is monitor-and-evaluate, not partner-immediately

## 11. Open Questions for Phase 2

1. **Systems Architect**: Technical design for rule comparison engine. Can rule normalization be partially automated? How to enforce architectural separation between B2B revenue and trust scoring?
2. **Incentive Designer**: How to incentivize payout data submission? What prevents gaming? Trust score algorithm design?
3. **Security Specialist**: Fraud vectors for submitted evidence. Threat model for a platform rating financial firms.
4. **Data Analyst**: Minimum sample size per firm for statistically meaningful scores. Selection bias handling.

---

*Phase 1 complete. All agents converged. Forwarding to Phase 2: Verification & Incentive Design.*
