# PropVerify — Market Sizing, Benchmarks & Metrics Framework

*Revised after challenge round — incorporates converged estimates with Domain Expert and cross-agent insights from UX Designer.*

## Executive Summary

This analysis provides bottom-up market sizing for PropVerify, a neutral trust and intelligence platform for the funded trader industry.

**Key findings:**

- **TAM (converged with Domain Expert): 2-4M** unique individuals who purchased at least one prop firm challenge in the past 12 months. The Product Lead's original 500K-1M estimate understated the market by 2-4x.
- **SAM (dual framework):** We present two SAM definitions because "addressable" means different things at different business stages:
  - **Base SAM (800K-1M):** Traders who would use a free verification/comparison tool at some point during the year. This is the user acquisition target.
  - **Bear SAM (200K-400K):** Traders who would pay for premium features OR actively contribute verification data. This is the monetizable core and the number that determines whether PropVerify is venture-scale.
- **Revenue opportunity:** Year 1 base-case revenue is **$480K-$780K**, scaling to **$4.5M-$6.5M** by Year 3. At the bear SAM, the business is lifestyle-scale ($2-3M Year 3). At the base SAM with strong B2B revenue, it reaches venture-scale ($6.5M+ Year 3). **B2B revenue is the critical path to venture-scale viability.**
- **Timing:** PropVerify has **6-18 months** before incumbent comparison sites (PropFirmMatch, TheTrustedProp) add verification features (competitive risk), and **18-36 months** before mandatory regulatory transparency requirements may reduce the need for independent verification (regulatory risk). Competitive timing is the binding constraint.
- **#1 risk:** The revenue model. PropVerify forfeits affiliate commissions — the proven, dominant revenue model in this space. B2B badges + B2C subscriptions are untested. Validate before building.

---

## 1. Bottom-Up Market Sizing

### 1.1 Total Addressable Market (TAM)

**Question: How many people participate in funded trader programs globally?**

#### Bottom-Up Methodology

We triangulate from three independent data points:

**Data Point 1: FTMO's disclosed accounts**
- FTMO reported 2.3M open trading accounts in 2024 (33% YoY growth)
- FTMO claims 1M+ unique traders
- FTMO allows up to 2 concurrent accounts per trader, so 2.3M accounts implies ~1.15-1.5M unique individuals at FTMO alone

**Data Point 2: Bloomberg / FPFX Tech industry data**
- Bloomberg (Dec 2025) reports 400+ firms offer funded trader challenges
- FPFX Tech, the largest technology provider, serves 100+ prop firms
- The three largest firms (FTMO, FundingPips, Alpha Capital Group) collectively report ~6M customers on their websites
- However, "customers" includes anyone who ever created an account, not active participants

**Data Point 3: Revenue-implied participants**
- FTMO generated $213M in 2023 turnover
- If FTMO represents ~10-15% of total industry revenue (as a market leader in a fragmented market of 300-400 firms), total industry revenue is $1.4-2.1B in challenge fees alone
- Alternative: If the top 10 firms generate 60% of revenue and collectively do ~$800M-$1.2B, total industry is $1.3-2.0B
- At an average challenge fee of $200-$350 (weighted across account sizes), this implies 4-10M challenge purchases per year
- With active traders purchasing 2-4 challenges per year, this implies 1-5M unique active individuals

**Data Point 4: Search volume proxy**
- Global monthly searches for "prop firm" hit 49,500 in Q2 2025 (all-time high)
- Using a standard multiplier of 50-100x for the ratio of interested users to searchers in niche financial products, this suggests 2.5-5M people with active interest

#### TAM Estimate (Converged with Domain Expert)

| Segment | Low Estimate | Mid Estimate | High Estimate | Confidence |
|---|---|---|---|---|
| Unique individuals who have purchased a prop firm challenge in the past 12 months | 2M | 3M | 4M | Medium |
| Annual challenge purchases (transactions) | 4M | 7M | 12M | Medium |
| Total annual challenge fee revenue | $1.4B | $2.8B | $5B | Medium-Low |

**Note on convergence:** The Domain Expert initially estimated 600K-1.5M; we estimated 1.5-4M. The discrepancy was definitional: the Domain Expert's figure underestimated top-firm customer counts (FTMO alone claims 1M+ traders). After reviewing Bloomberg's report that the top 3 firms have ~6M customers collectively, discounting by 40-50% for inactive/duplicates, and adding the long tail of 300+ smaller firms, both analyses converge on **2-4M** unique annual participants.

**Assessment of Product Lead's claim ("500K-1M active funded trader program participants globally"):** This understates the market by 2-4x. The 500K-1M range could describe the point-in-time snapshot of traders in an active challenge or funded account, but the annual participant count is significantly larger due to high churn (98% of funded traders leave within 6 months, per industry data).

**Confidence level: MEDIUM.** Firm-reported numbers are self-serving and likely inflated (accounts != unique humans). But multiple independent data points converge on 2-4M unique annual participants.

### 1.2 Serviceable Addressable Market (SAM)

**Question: Of the total market, how many traders would realistically consider using a verification/rating platform?**

#### Behavioral Segmentation

Not all traders are equal. We segment by behavior:

| Trader Segment | % of TAM | Estimated Size | Propensity to Use PropVerify |
|---|---|---|---|
| **One-and-done**: Buy one cheap challenge, fail, never return | ~40% | 800K-1.6M | Very Low — they churn before needing verification |
| **Casual repeaters**: Buy 2-3 challenges/year, mostly losing | ~25% | 500K-1M | Low-Medium — some would check ratings before buying |
| **Serious evaluators**: Buy 3-6 challenges/year, research firms carefully | ~20% | 400K-800K | HIGH — this is PropVerify's core audience |
| **Semi-professional**: Funded at 1+ firms, trading as significant income | ~10% | 200K-400K | HIGH — they have the most at stake |
| **Professional**: Full-time funded traders, multiple accounts | ~5% | 100K-200K | HIGH — they need portfolio-level firm intelligence |

#### The "Evaluating Mode" Derivation (Converged with Domain Expert)

The 98% funded-trader churn rate (within 6 months) is the key variable. It means the vast majority of active participants are perpetually re-evaluating firms:

- ~85-93% fail their current challenge and immediately re-enter "evaluating" mode
- ~7% reach payout, but 98% of those churn within 6 months — also back in "evaluating" mode
- Net: roughly 80-90% of active participants are in "evaluating/comparing" mode at any given time
- 80-90% of 2-4M TAM = **1.6-3.6M in "evaluating" mode annually**
- Of these, an estimated 30-40% would use a structured tool (the rest rely on Discord, YouTube, or price alone)
- This yields a **tool-use SAM of 500K-1.4M**

#### Dual-SAM Framework

"Addressable" means different things depending on the question being asked. We define two SAM levels with precise action thresholds:

| SAM Level | Definition | Action Threshold | Estimate | What It Determines |
|---|---|---|---|---|
| **Base SAM** | Traders who would register for and use a free verification/comparison tool at some point during the year | Creates an account and searches at least one firm | **800K-1M** | User acquisition ceiling; B2B value proposition ("X traders use PropVerify") |
| **Bear SAM** | Traders who would either pay for premium features OR actively contribute verification data | Subscribes to paid tier OR submits at least one verified payout | **200K-400K** | Monetizable core; determines venture-scale viability |

**Why both numbers matter:**

- The **Base SAM (800K-1M)** is the market PropVerify can realistically acquire as free users. This is the number that gives B2B pricing power — "200K traders use PropVerify monthly to choose firms" is a compelling pitch to prop firms paying for verified badges.
- The **Bear SAM (200K-400K)** is the market that generates direct B2C revenue. This is the number that determines whether PropVerify is a venture-scale business or a lifestyle business.

**The venture-scale test:**
- At the Bear SAM floor (200K monetizable users), 10% paid conversion at $10/month = **$2.4M/year in B2C revenue**. Combined with $1-2M in B2B revenue, this is a $3-4M business — viable but likely lifestyle-scale.
- At the Base SAM midpoint (900K users), 5-6% effective paid conversion (accounting for the UX Designer's Evaluator/Monitor split — see Section 2.1) at $10/month = **$5.4-6.5M/year in B2C revenue**. Combined with $2-4M in B2B revenue, this is a $7-10M business — venture-relevant.
- **Conclusion: PropVerify needs to capture a meaningful share of the Base SAM AND build strong B2B revenue to reach venture scale. B2C subscriptions alone, even at the base case, are insufficient.**

**The quarterly active addressable subset:** Not all 800K-1M Base SAM traders are evaluating simultaneously. At any given quarter, approximately 200K-400K are actively in "evaluating mode." This is the relevant number for user acquisition planning — PropVerify will see rolling cohorts, not a static user base.

**Confidence level: MEDIUM-LOW.** The segmentation percentages are estimated based on the 7% payout rate (FPFX data), the 98% churn stat, and general funnel dynamics in subscription-based consumer products. No direct survey data exists for this segmentation. The dual-SAM framework was developed through convergence between the Data Analyst (bottom-up behavioral segmentation) and the Domain Expert (top-down industry knowledge). The 30-40% tool-adoption rate assumption is the least grounded figure and should be validated via landing page tests.

### 1.3 Serviceable Obtainable Market (SOM)

**Question: How many traders can PropVerify realistically acquire in Year 1-3?**

Benchmarks from comparable platforms:
- Myfxbook (trading performance verification) has ~2M registered users, built over 10+ years
- PropFirmMatch (prop firm comparison, affiliate-funded) appears to have moderate but undisclosed traffic
- Payout Junction (payout tracker) is early-stage with limited disclosed metrics
- TradingView has 60M+ users but is a much broader platform

**Year 1 SOM estimate:**

| Metric | Bear | Base | Aggressive |
|---|---|---|---|
| Registered users (free tier) | 15,000 | 40,000 | 100,000 |
| Paying subscribers (B2C) | 600 | 2,400 | 8,000 |
| Blended B2C conversion rate | 4% | 6% | 8% |
| Prop firms paying for verification | 5 | 15 | 30 |
| % of Base SAM captured | ~2% | ~4% | ~10% |

**Year 3 SOM estimate:**

| Metric | Bear | Base | Aggressive |
|---|---|---|---|
| Registered users | 80,000 | 200,000 | 500,000 |
| Paying subscribers | 4,000 | 12,000 | 40,000 |
| Blended B2C conversion rate | 5% | 6% | 8% |
| Prop firms paying | 20 | 60 | 120 |
| % of Base SAM captured | ~8% | ~20% | ~50% |

**Confidence level: LOW.** SOM projections are inherently speculative for a pre-product startup. The critical variable is whether PropVerify achieves organic distribution through the trading community (Reddit, Discord, YouTube). The concentrated nature of the community is a positive signal for viral adoption. Conversion rates have been adjusted downward from the original 10% flat to 4-8% blended to account for the Evaluator/Monitor behavioral split (see Section 2.1).

---

## 2. Revenue Model Analysis

### 2.1 B2C Revenue (Trader Subscriptions)

**What would traders pay?**

Benchmarks from adjacent products:
- TradingView Pro: $14.95/month
- Myfxbook tools: Free (ad-supported)
- Prop Firm One (multi-account management): Tiered pricing, ~$10-30/month
- Trading analytics tools (Edgewonk, TraderVue): $29-$79/month

PropVerify's value is different — it's pre-purchase intelligence, not trading analytics. Closer analogs:
- Consumer Reports: $8.33/month (annual plan)
- Glassdoor Premium: $29.99/month
- Wirecutter / review sites: Free (affiliate-funded, which PropVerify explicitly avoids)

**Proposed pricing tiers:**

| Tier | Price | Features | Projected Mix |
|---|---|---|---|
| **Free** | $0 | Basic firm ratings, top-line payout data, limited comparisons | 90% of users |
| **Pro** | $9.99/month ($99/year) | Full payout analytics, detailed rule analysis, side-by-side comparisons, alerts on firm status changes | 8% of registered users |
| **Elite** | $24.99/month ($249/year) | API access, portfolio-level firm intelligence, early access to investigation reports, verified trader badge | 2% of registered users |

**Why these prices:** Traders already spend $200-$600 per challenge. A $10/month tool that prevents even one bad firm choice per year pays for itself 20-60x over. The willingness-to-pay ceiling is high relative to the cost of a single wrong decision.

#### Critical Adjustment: The Evaluator/Monitor Split

The UX Designer's analysis identified a structural issue with flat conversion assumptions: PropVerify's users divide into two behaviorally distinct segments with very different monetization potential.

| User Segment | % of Registered Users | Behavior | Paid Conversion Potential |
|---|---|---|---|
| **Evaluators** | ~70% | Visit to choose a firm, use the product 1-3 times, leave for months until next challenge purchase | Very Low (~1-2%) — they get value from the free tier and have no ongoing need |
| **Monitors** | ~30% | Already funded or actively trading; use PropVerify for ongoing intelligence, alerts, trend tracking | High (~15-20%) — ongoing need justifies subscription |

**Effective conversion math:**
- 70% Evaluators x 1.5% conversion = 1.05% of total users
- 30% Monitors x 17.5% conversion = 5.25% of total users
- **Blended effective conversion: ~6.3%** (not 10% as originally modeled)

This reduces B2C revenue projections by approximately 35-40% compared to the original model. The implication: **B2B revenue is the critical path to venture-scale viability, not B2C subscriptions.**

However, Evaluators are not worthless — they generate traffic volume that makes the B2B value proposition compelling ("X hundred thousand traders use PropVerify to choose firms" is the pitch to prop firms). Evaluators are the fuel for the B2B flywheel, not the revenue engine themselves.

### 2.2 B2B Revenue (Prop Firm Verification)

**What would prop firms pay?**

Prop firms spend heavily on customer acquisition. Key benchmarks:
- Affiliate commissions: $50-$300 per referred customer
- Estimated CAC for a mid-tier prop firm: $30-$100 per customer
- A "PropVerify Verified" badge is a trust signal that reduces friction in conversion — similar to how SSL certificates or BBB accreditation work

**Proposed B2B pricing:**

| Tier | Annual Price | Features | Target Segment |
|---|---|---|---|
| **Basic Verification** | $2,000-$5,000/year | Verified badge, basic payout data displayed | Small firms (< 5K customers) |
| **Enhanced Listing** | $10,000-$25,000/year | Detailed analytics dashboard, competitor benchmarking, featured placement | Mid-tier firms (5K-50K customers) |
| **Enterprise** | $50,000-$100,000/year | Custom analytics, API integrations, co-branded verification pages, exclusive data insights | Top 20 firms |

**Why firms would pay:** Legitimate firms suffer from guilt-by-association with scam firms. A verified badge from a neutral third party is a competitive differentiator. The 80-100 firm closures in 2024 have increased demand for trust signals. Firms already pay $50-$300 per customer in affiliate fees; paying $10K-$50K/year for a verification badge that improves conversion across all customers is rational.

### 2.3 Revenue Projections (Revised for Evaluator/Monitor Split)

**Base case** assumes 6% blended B2C conversion (post Evaluator/Monitor adjustment), Base SAM user acquisition trajectory, and moderate B2B adoption.

| Revenue Stream | Year 1 (Base) | Year 2 (Base) | Year 3 (Base) |
|---|---|---|---|
| B2C subscriptions | $230K | $780K | $2.3M |
| B2B verification fees | $250K | $1.0M | $2.8M |
| Data licensing / API | $0 | $100K | $500K |
| **Total** | **$480K** | **$1.9M** | **$5.6M** |

**Aggressive case** assumes 8% blended conversion (Monitors convert at 25%), strong organic growth, and B2B outperformance.

| Revenue Stream | Year 1 (Aggressive) | Year 2 (Aggressive) | Year 3 (Aggressive) |
|---|---|---|---|
| B2C subscriptions | $780K | $3.1M | $8M |
| B2B verification fees | $600K | $2.4M | $6M |
| Data licensing / API | $0 | $300K | $2M |
| **Total** | **$1.4M** | **$5.8M** | **$16M** |

**Bear case** assumes Bear SAM (200K-400K monetizable users), 5% blended conversion, and slow B2B uptake.

| Revenue Stream | Year 1 (Bear) | Year 2 (Bear) | Year 3 (Bear) |
|---|---|---|---|
| B2C subscriptions | $90K | $360K | $1.1M |
| B2B verification fees | $100K | $450K | $1.2M |
| Data licensing / API | $0 | $0 | $200K |
| **Total** | **$190K** | **$810K** | **$2.5M** |

**Interpretation:** The bear case ($2.5M Year 3) is a viable lifestyle business but not venture-scale. The base case ($5.6M Year 3) is venture-relevant if combined with demonstrated growth trajectory. The aggressive case ($16M Year 3) requires strong network effects and B2B outperformance. **In all scenarios, B2B revenue represents 40-50% of total revenue by Year 3** — making prop firm willingness-to-pay the single most important commercial assumption to validate.

**Key change from original model:** B2C revenue projections are 35-40% lower due to the Evaluator/Monitor split adjustment. B2B revenue projections are modestly higher to reflect increased emphasis on this revenue stream as the critical path.

---

## 3. Sensitivity Analysis

The revenue model is highly sensitive to four variables. All Year 3 figures below use the base-case assumptions as the starting point (200K registered users, 6% blended conversion, 60 paying firms at $47K average).

### 3.1 Sensitivity to Blended B2C Conversion Rate

| Blended Conversion | Implied Monitor Conversion | Year 3 Paying Users | Year 3 B2C Revenue |
|---|---|---|---|
| 4% (bear) | ~12% | 8,000 | $1.4M |
| 6% (base) | ~17.5% | 12,000 | $2.3M |
| 8% (aggressive) | ~25% | 16,000 | $3.1M |
| 10% (exceptional) | ~30% | 20,000 | $3.8M |

Note: 10% blended conversion requires Monitors converting at ~30%, which is at the high end of freemium SaaS benchmarks. Possible if the product achieves strong PMF with the Monitor segment, but should not be the planning assumption.

### 3.2 Sensitivity to User Acquisition

| Year 3 Registered Users | Year 3 Total Revenue (at 6% blended conversion) |
|---|---|
| 100,000 | $3.5M |
| 200,000 (base) | $5.6M |
| 400,000 | $9.2M |

### 3.3 Sensitivity to B2B Adoption

| Paying Firms (Year 3) | Avg Annual Fee | Year 3 B2B Revenue |
|---|---|---|
| 30 (bear) | $30K | $900K |
| 60 (base) | $47K | $2.8M |
| 120 (aggressive) | $50K | $6M |

**B2B is the swing variable.** The difference between 30 and 120 paying firms is $5.1M in Year 3 revenue — more impactful than any realistic change in B2C conversion rate.

### 3.4 Key Risk: Industry Contraction

If the prop firm industry contracts by 30-50% due to regulation:
- TAM shrinks proportionally
- However, remaining traders become MORE valuable (higher ARPU, higher willingness to pay for verification)
- B2B demand may increase as surviving firms seek to differentiate
- Net impact on PropVerify: Revenue may be flat or slightly down, but unit economics improve
- **This is the "sell shovels" hedge** — but it is an assumption, not a certainty (see Assumption A9 in Product Lead's register, now rated MEDIUM risk per cross-agent consensus)

**Important nuance on industry contraction:** If the market consolidates to 50-100 well-capitalized firms (from 300-400 today), the "which firm should I choose?" comparison problem becomes simpler. A market with 5-10 dominant firms is easy to evaluate independently — reducing PropVerify's value proposition. The "sell shovels" positioning protects against general downturn but NOT against extreme consolidation. This risk is rated MEDIUM (upgraded from Product Lead's original LOW) per consensus across Data Analyst and Domain Expert.

### 3.5 Timing Risk: Competitive vs. Regulatory Windows

| Risk Type | Window | Key Trigger Events | Impact on PropVerify |
|---|---|---|---|
| **Competitive** | **6-18 months** | PropFirmMatch adds verification features; TheTrustedProp upgrades "Green Tick" to data-driven verification; Payout Junction improves UX | If incumbents add verification before PropVerify builds a data moat, PropVerify loses its primary differentiator. These competitors have existing distribution and SEO rankings. |
| **Regulatory** | **18-36 months** | FCA ancillary activities regime (Jan 2027); CFTC CTA classification (no firm date); EU AI Act high-risk obligations (Aug 2026); mandatory licensing "expected 12-24 months" | If mandatory transparency requirements are imposed, the need for independent verification diminishes — the regulatory framework itself becomes the verification mechanism. |
| **Protocol** | **18-36 months** | VeritasChain (VCP) gains production adoption at prop firms; VCP becomes the conceptual standard for "what verification means" | If VCP is adopted at the infrastructure layer, PropVerify's proprietary verification layer is commoditized. PropVerify would need to position as a consumer-facing application layer on top of VCP. |

**Competitive timing is the binding constraint.** Regulatory and protocol risks are longer-horizon. PropVerify's strategy should prioritize speed to market with a "day one" product that works without firm cooperation, then build data network effects before incumbents close the feature gap.

---

## 4. Key Market Metrics & Industry Benchmarks

### 4.1 Industry-Level Benchmarks

| Metric | Value | Source | Confidence |
|---|---|---|---|
| Total prop firms operating | 300-400 (down from 400-500 pre-2024) | FPFX Tech, Finance Magnates | High |
| Firms shut down in 2024 | 80-100 | Finance Magnates Intelligence | High |
| Challenge pass rate | 14% (across 300K accounts) | FPFX Tech analysis | High |
| Funded-to-payout rate | 45% of funded traders | FPFX Tech analysis | High |
| Overall challenge-to-payout rate | ~7% | FPFX Tech (14% x ~50%) | High |
| Average payout as % of account | 4% | FPFX Tech analysis | High |
| FTMO 2023 revenue | $213M | FTMO financial disclosures / Finance Magnates | High |
| MyForexFunds fees collected | $310M (from 135K customers, pre-shutdown) | CFTC filings | High |
| Apex Trader Funding total payouts | $598M+ (cumulative since 2022) | Apex self-reported | Medium |
| Average challenge fee ($100K account) | $500-$650 | Cross-firm comparison | High |
| Average challenge fee ($10K-$25K account) | $100-$200 | Cross-firm comparison | High |
| Trader churn from funded accounts | 98% within 6 months | Industry data (2025) | Medium |
| Google search growth ("prop firm") | 880 to 49,500 monthly (2020-2025) | Google Trends | High |

### 4.2 Assessment of Product Lead's Specific Claims (Post-Challenge)

| Product Lead Claim | Assessment | Converged Estimate | Confidence |
|---|---|---|---|
| "500K-1M active participants globally" | **Understated by 2-4x.** FTMO alone claims 1M+ traders. Converged estimate with Domain Expert: 2-4M. The 500K-1M range approximates the quarterly active addressable subset, not the annual TAM. (Product Lead has since revised.) | **2-4M** unique annual participants | Medium |
| "$1,200-$3,000/year per trader on challenge fees" | **Accurate for the top 35% of spenders (serious evaluators + semi-pros) but not the typical participant.** The median participant spends $200-$400/year. The mean is $500-$1,000, pulled up by heavy spenders. (Product Lead has since added segment context.) | $200-$400 median; $1,200-$3,000 for serious evaluators (top 35%) | Medium |
| "10-20% goes to firms that ultimately fail to pay" | **Upper bound overstated.** Derivation: 80-100 firm closures in 2024 x ~$3M average revenue = ~$240M lost fees / $2-5B total industry = 5-12%. Not all closed firms failed to pay; some shut down gracefully. (Product Lead has since revised to "approximately 10%.") | **~10%** (range 5-15%); ~$200-500M annually in lost fees | Medium-Low |
| "300+ firms" | **Confirmed.** FPFX Tech and Bloomberg report 400+ firms. After 2024 consolidation, 300-400 is accurate. | **300-400** active firms | High |
| "$2B+ industry" | **Conservative as a floor.** Bottom-up analysis suggests $1.4-5B in annual challenge fees. Broader industry estimates (WorldMetrics, For Traders) cite $12-20B but with unclear methodology. | **$1.4B-$5B** annual challenge fee revenue | Medium |
| A9: "Sell shovels protects against downturns" (Low risk) | **Risk level understated.** Industry contraction shrinks TAM proportionally; extreme consolidation (3-5 dominant firms) eliminates the comparison problem entirely. Converged assessment: MEDIUM risk. (Product Lead has since upgraded to Medium.) | Risk level: **MEDIUM** | Cross-agent consensus |

### 4.3 Competitive Landscape: VeritasChain (VCP) Assessment

*Added post-challenge round per orchestrator request.*

**What VCP is:** An open cryptographic audit protocol for creating immutable, verifiable audit trails in trading systems. VCP v1.0 launched November 2025; v1.1 released January 2026. Developed by the VeritasChain Standards Organization (VSO), founded by Tokachi Kamimura, headquartered in Tokyo.

**What's real:**
- Open-source reference implementations for MetaTrader 5 and TradingView (published on GitHub)
- Protocol submitted to 19 regulatory authorities and the IETF SCITT Working Group (as `draft-kamimura-scitt-vcp`)
- Partnership with ABLENET (backed by Mitsui & Co., Sumitomo Mitsui Banking Corp, Development Bank of Japan) — production deployment planned Q1 2026
- propfirm.pl (Poland's leading prop trading review platform) announced alignment with VCP concepts in January 2026
- Technically sound: Merkle-tree hash chains, blockchain anchoring, UUID v7 event sequencing, three-layer integrity architecture

**What's uncertain:**
- No confirmed production deployment at any prop firm as of February 2026
- The ABLENET partnership provides institutional credibility but ABLENET is an infrastructure provider, not a prop firm
- propfirm.pl "alignment with concepts" is educational/editorial, not operational integration
- IETF standardization processes typically take 2-5 years; the draft submission is early-stage
- VSO organizational depth (headcount, funding) is unclear
- Unattributed case study claims on VCP website ("one firm went from +124 payout tickets/week to 0 disputes for 27 days") lack named sources

**Threat assessment: MEDIUM (long-term)**

VCP is technically impressive but commercially pre-revenue and pre-adoption. It does not represent a near-term competitive threat. However, three factors prevent a LOW rating:
1. The ABLENET partnership gives institutional credibility beyond a solo-founder project
2. The EU AI Act deadline (August 2, 2026) creates genuine regulatory demand for audit trail infrastructure — VCP is positioning to meet this need
3. If VCP establishes itself as the conceptual vocabulary for "what verification means" in the prop firm space (via partnerships like propfirm.pl), it becomes the framework others build on — including potentially PropVerify

**Recommended strategy:** Build a lightweight, proprietary verification approach for day one (trader-submitted evidence + public data cross-referencing). Monitor VCP adoption quarterly. If VCP gains production traction at 2+ prop firms by mid-2026, evaluate integration as a consumer-facing application layer on top of VCP infrastructure. Do not bet PropVerify's architecture on an unproven standard.

**What is NOT the VCP threat:** The more immediate competitive risk comes from PropFirmMatch, TheTrustedProp, and Payout Junction — existing platforms with established distribution that could add lightweight verification features in months without needing a cryptographic protocol. This is rated HIGH competitive risk (6-18 month window).

---

## 5. Product-Market Fit Metric

### 5.1 The One Metric That Matters (Pre-Launch to Launch)

**Metric: Verified Payout Submission Rate**

- **Definition:** Of traders who create a PropVerify account, what percentage submit at least one verified payout (screenshot, API connection, or broker statement) within 30 days of registration?
- **Why this metric:** PropVerify's entire value proposition depends on traders voluntarily contributing data. If traders don't submit payout verifications, the platform has no unique data and no moat. This is the single highest-risk assumption (A1 in the Product Lead's register).
- **Target thresholds:**

| Level | Verified Payout Submission Rate | Interpretation |
|---|---|---|
| Red | < 5% | Product concept may be flawed; traders don't trust or value the verification process |
| Yellow | 5-15% | Concept validated but friction too high; iterate on UX and incentives |
| Green | 15-30% | Strong signal; proceed to scale |
| Exceptional | > 30% | Network effects likely; accelerate growth investment |

- **Baseline:** No direct comparable exists. Myfxbook's account verification rate is an imperfect proxy (estimated 20-40% of registered users link a trading account). Glassdoor's review submission rate for new registrants is approximately 10-20%.

### 5.2 Secondary PMF Indicators

| Metric | Definition | PMF Threshold |
|---|---|---|
| **7-day retention** | % of new registrants who return to PropVerify within 7 days | > 25% |
| **Organic referral rate** | % of new users acquired via referral or organic search (not paid) | > 60% |
| **Firm search-to-decision ratio** | % of users who search a firm and then report making a purchase decision influenced by PropVerify | > 10% |
| **NPS among verified users** | Net Promoter Score among users who have submitted at least one verification | > 40 |
| **B2B inbound rate** | Prop firms reaching out to PropVerify for verification (vs. PropVerify doing outbound sales) | > 30% of B2B pipeline from inbound |

### 5.3 Anti-Metrics (What NOT to Optimize)

| Anti-Metric | Why It's Dangerous |
|---|---|
| Total registered users | Vanity metric. Users who never contribute data or return have zero value. |
| Number of firm profiles | Easy to populate but meaningless without verified data behind them. |
| Page views | Traffic without engagement is noise. |
| Social media followers | Does not correlate with platform trust or data contribution. |

---

## 6. Benchmark Metrics Framework for PropVerify Operations

### 6.1 Acquisition Metrics

| Metric | Definition | Benchmark Target | Data Source |
|---|---|---|---|
| CAC (B2C) | Cost to acquire a registered user | < $5 (organic-heavy model) | Marketing spend / new registrations |
| CAC (B2C paid) | Cost to acquire a paying subscriber | < $30 | Paid marketing spend / new subscribers |
| CAC (B2B) | Cost to acquire a paying prop firm | < $2,000 | Sales + marketing spend / new firm contracts |
| Organic acquisition share | % of new users from organic channels | > 70% | Attribution tracking |
| Referral coefficient | Average referrals per active user | > 0.3 | Referral tracking |

### 6.2 Engagement Metrics

| Metric | Definition | Benchmark Target | Data Source |
|---|---|---|---|
| Monthly Active Users (MAU) | Users who visit PropVerify at least once in 30 days | Growing MoM | Product analytics |
| Verification submissions/month | New payout verifications submitted per month | Growing MoM, > 500 by Month 6 | Platform events |
| Reviews per firm | Average verified reviews per listed firm | > 10 for top 50 firms by Month 6 | Platform data |
| Search-to-profile-view rate | % of searches that lead to viewing a firm profile | > 60% | Product analytics |

### 6.3 Monetization Metrics

| Metric | Definition | Benchmark Target | Data Source |
|---|---|---|---|
| Free-to-paid conversion (blended) | % of all registered users who become paying subscribers | 4-8% (post Evaluator/Monitor adjustment) | Billing system |
| Monitor-segment conversion | % of Monitor-segment users who become paying subscribers | 15-25% | Billing system + segment tagging |
| Monthly churn (B2C) | % of paying subscribers who cancel per month | < 5% | Billing system |
| ARPU (B2C) | Average revenue per paying user per month | $10-$15 | Revenue / paying users |
| LTV (B2C) | Lifetime value of a paying subscriber | > $150 | ARPU / churn rate |
| LTV:CAC ratio | Ratio of lifetime value to acquisition cost | > 3:1 | Calculated |
| B2B contract renewal rate | % of prop firm contracts renewed annually | > 75% | CRM |

### 6.4 Data Quality Metrics

| Metric | Definition | Benchmark Target | Data Source |
|---|---|---|---|
| Verification accuracy rate | % of submitted verifications that pass fraud checks | > 95% | Verification pipeline |
| Data freshness | Average age of the most recent payout data per firm | < 30 days for top 50 firms | Platform data |
| Coverage ratio | % of active prop firms with at least 5 verified data points | > 50% of top 100 firms by Month 12 | Platform data |
| False positive rate (fraud) | % of legitimate submissions flagged as fraudulent | < 2% | Verification pipeline |

---

## 7. Data Sources & Confidence Assessment

| Data Source | Type | What We Used It For | Confidence in Source |
|---|---|---|---|
| FTMO financial disclosures (via Finance Magnates) | Firm-reported, partially audited | Revenue benchmarking, account counts | High — publicly reported financials |
| FPFX Tech analysis (300K accounts, 10 firms) | Third-party technology provider data | Pass rates, payout rates, industry benchmarks | High — large sample, independent provider |
| CFTC filings (MyForexFunds case) | Regulatory filing | Revenue and customer count for MFF | High — legal proceeding |
| Bloomberg reporting (Dec 2025) | Journalism | Firm count, customer estimates | High — reputable source with named sources |
| Finance Magnates Intelligence | Industry publication | Firm closures, consolidation data | Medium-High — industry insider, may have bias |
| Google Trends | Public data | Search interest as demand proxy | Medium — proxy metric, not direct measurement |
| Individual firm websites | Self-reported | Customer counts, payout claims | Medium-Low — incentive to inflate |
| WorldMetrics / For Traders estimates | Aggregated estimates | Overall market size | Low — methodology unclear, wide variance ($12B-$20B) |
| PropVerify-specific projections (SOM, revenue) | Our own modeling | Forward-looking estimates | Low — pre-product, assumption-heavy |

---

## 8. Open Questions & Risks

### 8.1 Top 3 Concerns (Revised Post-Challenge)

1. **The revenue model is the #1 existential risk.** PropVerify forfeits affiliate commissions — the proven, dominant revenue model in the prop firm review space. Every existing comparison site (PropFirmMatch, TheTrustedProp, BestPropFirms, PropFirmGorilla) runs on affiliate commissions of $50-$300 per referral. PropVerify's "no affiliate" positioning is its core differentiator, but it creates a revenue vacuum that must be filled by less-proven streams (B2B badges + B2C subscriptions). The Evaluator/Monitor split means B2C revenue alone is likely insufficient. **B2B willingness-to-pay (prop firms paying $2K-$100K/year for verification badges) is the single most important commercial assumption and must be validated before building.** Pre-sell to 5-10 firms before committing engineering resources.

2. **The Evaluator/Monitor split means ~70% of users generate no direct revenue.** Evaluators visit to choose a firm, use the product 1-3 times, and leave for months. Only Monitors (ongoing intelligence users, ~30% of registered users) have meaningful conversion potential. This is not fatal — Evaluators generate traffic volume that powers the B2B value proposition — but it means the business model must be explicitly designed around B2B revenue as the primary engine, with B2C subscriptions as a complement.

3. **Competitive timing (6-18 months) is the binding constraint.** PropFirmMatch, TheTrustedProp, and Payout Junction already have established distribution and could add verification features in months. The "day one" product must work without firm cooperation (trader-submitted evidence + public data), must be differentiated enough to survive incumbent feature-matching, and must build a data moat before the window closes.

### 8.2 Post-Challenge Status of Product Lead Claims

The following claims were challenged during the Phase 1 challenge round. The Product Lead has revised their deliverable to address these. Current status:

| Claim | Original Issue | Resolution | Status |
|---|---|---|---|
| "500K-1M active participants" | Understated by 2-4x | Revised to reference converged 2-4M TAM and 800K-1M SAM | **Resolved** |
| "$1,200-$3,000/year on challenge fees" | No segment specification | Revised to specify this applies to serious evaluators (top 35%); median added ($200-$400) | **Resolved** |
| "10-20% goes to bad firms" | Upper bound overstated; no methodology | Revised to "approximately 10%" with derivation methodology | **Resolved** |
| A9 risk level (Low) | Understated; both DA and DE disagree | Upgraded to Medium risk | **Resolved** |
| Competitive analysis blind spots | Missed VCP, Payout Junction, TheTrustedProp verification features | Competitive landscape expanded in Domain Expert deliverable; VCP assessed as MEDIUM long-term threat | **Resolved** |

### 8.3 Remaining Open Questions for Phase 2+

- **Will prop firms actually pay for verification badges?** No pre-sales data exists. This must be validated in Phase 4 (Growth & Adoption Strategy) via outreach to 10+ legitimate firms.
- **What is the minimum viable data set for launch?** The UX Designer estimates ~600 verified payouts across top 20 firms. How long does pre-launch data collection take? Can this be bootstrapped via a Discord bot or Reddit integration?
- **How should PropVerify handle the B2B conflict of interest?** Rating firms AND selling to them is the "Yelp problem." The Product Lead has proposed architectural separation (scores algorithmically independent of payment status). This needs stress-testing in Phase 2.
- **What is the 30-40% tool-adoption rate assumption grounded in?** This is the least-validated figure in the SAM derivation. A landing page test or survey targeting 500+ traders in prop trading Discord servers could provide real data.

---

## Methodology Notes

All estimates in this document follow these principles:

1. **Bottom-up over top-down.** We build from firm-level data upward rather than starting with a large number and subdividing.
2. **Triangulation.** Each major estimate uses at least two independent data points.
3. **Conservative bias.** Where ranges exist, we present the full range but anchor narrative on the conservative-to-mid estimate.
4. **Explicit confidence levels.** Every estimate is tagged with HIGH / MEDIUM / LOW confidence.
5. **Distinguishing "we know" from "we assume."** Hard data (FTMO revenue, CFTC filings, FPFX pass rates) is separated from extrapolations and assumptions.

---

*Prepared by: Data Analyst Agent | Phase 1: Vision & Problem Framing*
*Original: 2026-02-22 | Revised: 2026-02-23 (post-challenge round)*
*Convergence partners: Domain Expert (market sizing, timing, VCP), UX Designer (Evaluator/Monitor split)*
