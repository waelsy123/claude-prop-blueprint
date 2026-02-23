# PropVerify — Problem Statement, Value Proposition & Assumption Register

**Version**: 2.0 (Post-Challenge Revision)
**Changes from v1**: Incorporated challenges from Domain Expert (8 items), Data Analyst (3 items), and UX Designer (5 items). Major revisions: corrected market size, replaced persona, added 3 competitors, redesigned moment of magic, added "day one" product concept, upgraded risk ratings, added behavioral segmentation, added conflict-of-interest analysis.

---

## Problem Statement

### The Problem in One Sentence

Funded prop trading has become a $12-20B global industry with 300-400 firms, but traders have no reliable, neutral way to compare firm rules, verify which firms actually pay out, or detect early warning signs of firm instability — creating an information asymmetry that costs the average serious trader approximately $120-$300/year in losses to unreliable firms, and the industry billions in eroded trust.

### Who Has This Problem

The prop firm trust problem affects different traders in different ways. Based on FPFX Technology data (300,000+ accounts) and industry analysis, we identify two behavioral segments rather than one demographic group.

**Segment 1: Evaluators (60-70% of PropVerify's addressable users)**

These are traders actively choosing or switching prop firms. They include:

- **The Overwhelmed Newcomer** (e.g., Jessica, 24, Texas): Has never bought a challenge. Faces 300+ firms, all claiming to be "the best." Googles "best prop firm 2026" and gets affiliate blogs. Needs structured comparison and filtering to make her first $200-$400 decision. Will use PropVerify once, choose a firm, and may not return for 3-6 months. **Jessica is traffic, not a recurring user.** The business model cannot depend on her retention.

- **The Burned Veteran** (e.g., Kofi, 32, Ghana): Has been burned by a firm collapse or denied payout. Extremely skeptical. Needs hard verification proof — not stars, not badges, but cryptographic or document-backed evidence of real payouts, ideally with geo-specific data for his region. Will engage deeply if the data is credible. **Kofi is a potential converter** — burned traders have the highest willingness to pay for trustworthy information.

Industry reality check (from Domain Expert): The Product Lead's original "Alex" persona — a disciplined semi-pro with consistent 2-5% monthly returns — represents only 5-10% of the market. FPFX data shows only 14% pass challenges and 7% ever reach payout. The typical prop firm customer is a newer trader (1-2 years experience) repeatedly buying $50-$300 challenges and comparison-shopping on price and rule simplicity.

**Segment 2: Monitors (30-40% of PropVerify's addressable users)**

These are traders already funded at one or more firms who need ongoing intelligence:

- **The Scaling Professional** (e.g., Marcus, 35, London): Funded with 3 firms simultaneously, managing $250K+ in combined funded capital. Needs trend data, early warning signals, and firm health monitoring. His nightmare is missing the signs that a firm is deteriorating before he loses a $5,000 monthly payout. **Marcus is the revenue engine** — he returns daily, has high willingness to pay for premium features, and contributes data as a byproduct of monitoring.

**Critical segmentation insight** (from UX Designer): The business model must be viable on the Monitor segment alone. Evaluators drive acquisition (SEO traffic, social sharing) but have low retention. Monitors drive revenue (subscriptions, data contribution, community engagement). If PropVerify only attracts Evaluators, it's a content site, not a business.

### The Cost of the Status Quo

| Cost Category | Impact |
|---|---|
| **Direct financial loss** | Serious traders spend $600-$3,000/year on challenges (top 35%); median participant spends $200-$400/year. Approximately 10% of spending goes to firms that ultimately fail to honor payouts (extrapolated from 80-100 firm closures in 2024 against ~400 total firms; caveat: this is an estimate, not measured data). |
| **Opportunity cost** | Weeks of disciplined trading wasted on unreliable firms |
| **Emotional cost** | Constant anxiety about whether a firm will honor its commitments; trader burnout and cynicism across the entire industry |
| **Market-level cost** | Legitimate firms suffer from the reputation damage caused by bad actors; the entire industry's credibility is eroded |
| **Regulatory cost** | Lack of transparency invites regulatory crackdowns that could harm even well-run firms |

### Why Now

1. **Industry at an inflection point**: The prop firm industry grew ~10x from 2019-2024, reaching $12-20B globally. This rapid growth attracted bad actors, and the first major collapses (MyForexFunds seizure by CFTC, True Forex Funds shutdown, FCA-coordinated arrests in June 2025) have shaken trader confidence. Traders are actively seeking trustworthy information.

2. **Regulatory attention accelerating**: The CFTC, FCA, and other regulators are actively scrutinizing prop firms. Mandatory licensing is expected in some jurisdictions by late 2026-2027. A neutral verification layer could help the industry self-regulate, but the window to establish this role is narrow — regulatory mandates may eventually require what PropVerify offers voluntarily, reducing differentiation.

3. **Data availability — with caveats**: cTrader's Open API is robust and MetaApi provides cloud REST APIs for MT4/MT5. However, API access is more restricted post-MetaQuotes crackdown (February 2024). Firms using DXtrade or proprietary platforms may have no external API. **PropVerify's "day one" product must work WITHOUT firm API cooperation** — using publicly available data, trader-submitted evidence, and community intelligence. API-based verification is a "day two" aspiration that deepens the moat.

4. **Community infrastructure exists**: The funded trader community is concentrated in identifiable channels (Discord servers, r/FundedTraders, r/PropTrading, Twitter/X). Reaching them is a distribution problem, not a discovery problem. Nigeria and India are the fastest-growing markets with the highest scam exposure and lowest regulatory protection — these are the most passionate potential users.

5. **Trust vacuum is partially filled but still wide open**: Several players have entered this space — VeritasChain (VCP, cryptographic audit protocol), Payout Junction (payout tracking), TheTrustedProp (trust badges and scam flagging). However, these solutions are fragmented, early-stage, or compromised by their own incentive structures. No single platform combines structured comparison, verified data, and ongoing monitoring in a way that serves all trader segments. The window exists but is narrowing — estimated 12-18 months of competitive advantage before incumbents add verification features or protocol standards emerge.

---

## Key Insight

**The prop firm industry has a "Yelp problem" — but with higher stakes.** Unlike restaurants where a bad Yelp review costs you a $30 meal, a misleading prop firm review can cost a trader $300-$600 in challenge fees and weeks of disciplined trading. The stakes are high enough to support a dedicated platform, but the existing players (affiliate blogs, review sites) profit from the opacity.

PropVerify is not a prop firm. It's the trust infrastructure the industry needs. When an industry is chaotic and consolidating, the most durable business isn't one more competitor; it's the neutral platform that helps everyone make better decisions.

**The "sell shovels" positioning has limits**: If the industry contracts significantly (a realistic scenario given regulatory pressure and consolidation), PropVerify's addressable market contracts proportionally. This is a Medium risk, not a certainty — but PropVerify must identify adjacent markets (retail brokerage comparison, signal provider verification, trading education reviews) as a contingency.

---

## Value Proposition

**One-sentence value prop**: PropVerify gives funded traders the first standardized, side-by-side comparison of prop firm rules, requirements, and verified payout data — replacing affiliate noise and scattered community intelligence with structured, transparent information so they can invest their challenge fees with confidence.

### The "So What?" Drill-Down

- **Level 1**: "We compare and verify prop firms." → *So what?*
- **Level 2**: "So traders can see exactly how Firm A's drawdown rules differ from Firm B's, which firms actually pay, and which are showing warning signs." → *So what?*
- **Level 3**: "So they stop wasting money on unreliable firms and can focus their capital on firms that are transparent and consistent." → *So what?*
- **Level 4**: "So trading as a funded trader becomes a calculable career path rather than a gamble — and legitimate firms get rewarded for transparency, creating a virtuous cycle that improves the entire industry."

### Moments of Magic (Segment-Specific)

Each behavioral segment has a different entry point and "aha moment":

| Segment | Entry Point | Moment of Magic | What They See |
|---|---|---|---|
| **Evaluator — Newcomer (Jessica)** | Comparison/filter tool | Goes from 300 firms to 5 shortlisted | Enters her criteria (instrument, budget, drawdown tolerance) → gets a manageable shortlist sorted by trust score. The magic is structure imposed on chaos. |
| **Evaluator — Burned Veteran (Kofi)** | Firm profile page | Sees verified payout proof for a specific firm | Verified payout count with methodology explained, geo-tagged payout data for his region, payout trend line. The magic is hard evidence replacing anecdotes. |
| **Monitor (Marcus)** | Monitoring dashboard | Sees a trend alert for his firm | "Firm B's average payout time has increased 300% in 60 days" — actionable intelligence he can't get anywhere else. The magic is early warning. |

**The primary hook at launch** (from Domain Expert): A **standardized rule comparison engine** that normalizes the different terminology, drawdown calculations, and restriction policies across firms into a comparable format. This doesn't exist anywhere, is immediately useful to all segments, and does NOT require firm cooperation to build (rules are publicly available). Payout verification is layered on top as the product matures.

### Day One vs. Day Two Product

| | Day One (Launch — no firm cooperation needed) | Day Two (6-12 months — earned firm cooperation) |
|---|---|---|
| **Data source** | Public rules, trader-submitted evidence, community intelligence | API-based verification, firm-provided data |
| **Core feature** | Standardized rule comparison engine + community-validated ratings | Verified payout tracking + firm health monitoring |
| **Verification level** | "Community-verified" (crowd-sourced, cross-referenced) | "PropVerify Verified" (API-confirmed, cryptographically auditable) |
| **Trust signal** | Transparent methodology + verified reviewer identity | Immutable verification trail + real-time data |

This phasing addresses the Domain Expert's critical challenge: the product must deliver value before any firm cooperates. The comparison engine built on publicly available rules is the wedge; verified payout data is the moat built over time.

### Competitive Differentiation (Grounded in Specific Mechanisms)

| Alternative | What It Does Well | Where It Falls Short | PropVerify's Specific Differentiation |
|---|---|---|---|
| **VeritasChain (VCP)** | Open cryptographic audit protocol; technically robust (Merkle trees, Ed25519 signatures) | Pre-revenue, pre-adoption, infrastructure layer not consumer-facing, no rule comparison or community features | PropVerify is a consumer product, not a protocol. Could INTEGRATE VCP as verification backend while providing the UX, community, and comparison layers VCP lacks. |
| **Payout Junction** | Dedicated payout tracking with real-time history and rankings | Focused solely on payouts; no rule comparison, no community validation, limited analytical depth | PropVerify provides the full picture: rules + payouts + community + monitoring. Payout data is one input, not the whole product. |
| **TheTrustedProp** | "Green Tick" trust badges, scam flagging, annual awards | Badge methodology is opaque, funding model unclear, editorial approach doesn't scale | PropVerify's trust scores are algorithmically derived from transparent inputs with published methodology. Scores are not editorially assigned. |
| **PropFirmMatch** | Good comparison UI, 6,000+ reviews | Affiliate-funded (rankings influenced by revenue), reviews are unverified | PropVerify has no affiliate relationships. Reviews require verified trader identity. Rule comparison uses standardized methodology. |
| **Trustpilot** | Large user base, brand recognition | Generic platform; no prop-firm-specific features, no trader verification, easily gamed | Domain-specific scoring, verified reviewers (must prove trading account), structured data (not just star ratings). |
| **Reddit / Discord** | Authentic community voices, real-time | Unstructured, noisy, fragmented across 100+ servers, no verification, anecdotal | Structures and aggregates cross-community intelligence with verification layer. Embed into communities (Discord bot) rather than replace them. |
| **Affiliate review blogs** | SEO-optimized, easy to find | Rankings determined by commission rates, not quality | No affiliate revenue = no bias. Comparison based on standardized rule analysis and verified data. |
| **Prop firm websites** | Self-reported payout claims (FundedNext: $144.4M, Apex: $598M+) | Self-reported = unverifiable. No independent audit. No standardized comparison. | Independent verification of claims. Top firms' numbers may be confirmed (which validates PropVerify's methodology), while weaker firms' gaps become visible. |

### Honest Assessment of Competitive Risk

- **The "we're first to market" claim is false.** VeritasChain, Payout Junction, and TheTrustedProp are already building pieces of this. PropVerify's advantage is not being first — it's being the most comprehensive (rules + payouts + community + monitoring in one platform) and the most trustworthy (transparent methodology, no affiliate revenue).
- **Affiliate model is deeply entrenched.** PropFirmMatch has 6,000+ reviews and a revenue model that works. PropVerify must prove an alternative revenue model before it can claim superiority.
- **PropVerify's moat deepens over time** — but only if it achieves sufficient data density before competitors add verification features. The cold start problem is existential.
- **VCP (VeritasChain) is a potential partner, not just a competitor.** If VCP becomes the industry standard for verification infrastructure, PropVerify should integrate it rather than compete with it. The consumer experience layer is PropVerify's real moat, not the verification protocol.

---

## Target Audience

### Behavioral Segmentation

| Segment | Sub-Persona | Size Estimate | Geography | Key Need | PropVerify Feature | Revenue Potential |
|---|---|---|---|---|---|---|
| **Evaluators** | Newcomer (Jessica) | 400K-800K/year | Global, concentrated Nigeria/India/SE Asia | Structured comparison, confidence in first decision | Rule comparison engine, trust scores, filtering | Low (free tier, one-time use) — but high SEO value |
| **Evaluators** | Burned Veteran (Kofi) | 150K-400K/year | Global, disproportionately emerging markets | Hard verification proof, geo-specific data | Verified payout data, firm profile pages, scam alerts | Medium (potential premium convert after trust is earned) |
| **Monitors** | Scaling Professional (Marcus) | 100K-250K/year | Concentrated US/UK/UAE | Ongoing intelligence, early warnings, trend data | Monitoring dashboard, alerts, historical trends | High (subscription revenue, data contributor) |

**Converged market sizing** (Data Analyst + Domain Expert agreement):
- **TAM**: 2-4M unique annual funded trader program participants globally
- **SAM**: 800K-1M traders who would actively use a prop firm intelligence platform
- **Quarterly active addressable**: 200K-400K traders actively comparing or switching firms in any given quarter
- **Competitive window**: 6-18 months before incumbents add verification features
- **Regulatory window**: 18-36 months before mandatory transparency requirements

Note: B2C revenue primarily comes from the Monitor segment (~30% of SAM). Evaluators (~70%) are high-volume free-tier traffic. Effective paid conversion across all users is ~5-6%, not 10%. This makes B2B revenue the critical path to viability.

### Prop Firms as B2B Customers — With Conflict-of-Interest Safeguards

Legitimate prop firms have an incentive to be independently verified — it's a competitive advantage in a low-trust market. However, PropVerify rating firms AND selling services to firms creates a structural conflict of interest (the "Yelp problem"). This must be addressed architecturally, not just as policy:

1. **"Verified" status is earned, not purchased.** A firm earns "PropVerify Verified" by opening its data to independent verification — a process, not a product. Firms cannot buy verification status.
2. **Trust scores are algorithmically independent.** The scoring algorithm cannot access whether a firm is a paying customer. This is a hard technical constraint enforced in the codebase, not a policy guideline.
3. **Paid services are analytically separate.** Firms can purchase analytics dashboards (their own performance data, industry benchmarks) and enhanced listing features (more detail, faster updates). These are clearly labeled as "Sponsored" or "Enhanced" — distinct from trust scores.
4. **Transparency as a feature.** PropVerify publishes its scoring methodology. Any user can see exactly how scores are calculated. This is the opposite of Yelp's opaque algorithm.

B2B revenue streams (with safeguards):
- **Firm Analytics Dashboard**: $2K-$10K/year — own performance data, industry benchmarks, trader sentiment
- **Verification Process**: $5K-$25K/year — cost recovery for independent data audit (not a "badge purchase")
- **Enhanced Listing**: $1K-$5K/year — more detail, media, faster profile updates (clearly labeled, no score impact)

### Emerging Market Priority

Nigeria and India are the fastest-growing prop trading markets and have the highest scam exposure with the lowest regulatory protection. PropVerify's most passionate potential users are in Lagos and Mumbai, not London and New York.

Product implications:
- Mobile-first design (primary access device in emerging markets)
- Low-bandwidth optimization (not everyone has 100Mbps)
- Geo-tagged payout data (payout reliability varies by country — firms may pay UK traders reliably but delay Nigerian traders)
- Localization roadmap (English first, then French/Yoruba for West Africa, Hindi for India)

---

## Assumption Register

| # | Assumption | Risk Level | Testable? | Validation Method | Status |
|---|---|---|---|---|---|
| A1 | Traders will submit payout verification data (screenshots, bank receipts) | High | Yes | Landing page with "verify your payout" CTA — measure conversion before building. Target: 5%+ submission rate from registered users. | Untested |
| A2 | PropVerify can build a useful "day one" product using only public data and trader-submitted evidence (without firm API cooperation) | High | Yes | Build the rule comparison engine using publicly available firm rules. Validate with 50 traders: does this help them make decisions? | Untested |
| A3 | The market is large enough to sustain a standalone business (SAM of 525K-1.4M) | Medium | Partially | Bottom-up market sizing complete (Data Analyst). Willingness-to-pay survey with 500+ target traders is essential next step. | Partially validated (sizing done, WTP not tested) |
| A4 | Verified data will be meaningfully more trusted than unverified reviews | Medium | Yes | A/B test: show users verified vs. unverified reviews, measure engagement and decision confidence | Untested |
| A5 | Prop firms will eventually cooperate with verification (post-consumer demand) | Medium | Yes | Pre-sell verification process to 5 firms after achieving 10K+ monthly active traders. Gauge interest. | Untested |
| A6 | The regulatory environment will not classify PropVerify as a financial advisor or rating agency | High | Partially | Legal review (Phase 3); comparison with existing financial review platforms (Trustpilot, NerdWallet) | Untested |
| A7 | Community-driven data collection can scale without quality degradation | Medium | Yes | Pilot with 100 verified traders; measure data quality, false submission rate, gaming attempts | Untested |
| A8 | Traders will use PropVerify alongside (not instead of) existing channels — or PropVerify can embed into existing channels (Discord bot, Reddit integration) | Medium | Yes | Test both approaches: standalone site vs. embedded tools. Measure engagement per channel. | Untested |
| A9 | The "sell shovels" positioning provides some hedge against industry downturns — but PropVerify's TAM shrinks if the industry contracts significantly | **Medium** | Partially | Monitor industry contraction indicators. Identify adjacent markets (retail brokerage comparison, signal provider verification) as contingency. | Risk acknowledged, mitigation planned |
| A10 | API-based verification is technically feasible for cTrader and MT4/MT5 via MetaApi — but NOT for all platforms (DXtrade, proprietary) | Medium | Yes | Technical spike: attempt API verification on cTrader, MT5 via MetaApi, DXtrade. Document success/failure per platform. | Untested |
| A11 | Users will perceive PropVerify's firm-facing revenue as independent from trader-facing ratings (conflict of interest managed through architectural separation) | **High** | Yes | User research: present the business model to 20 target traders. Do they trust a platform that also sells services to the firms it rates? What safeguards do they need to see? | Untested |
| A12 | PropVerify can accumulate a minimum viable data set (~600 verified payouts across top 20 firms) before public launch | **High** | Yes | Pre-launch data collection campaign: partner with trading communities, offer incentives for early data submission. Track data accumulation rate. | Untested |
| A13 | The 12-18 month competitive window is sufficient to achieve data density before incumbents add verification features | Medium | Partially | Monitor competitor feature releases. Track PropVerify's data growth rate vs. estimated competitor timelines. | Untested |

---

## Open Questions for Subsequent Phases

- **Systems Architect** (Phase 2): How feasible is API-based verification across major platforms? What's the technical design for the "day one" product (rule comparison engine built on public data)? How do we enforce the architectural separation between B2B revenue and trust scoring?
- **Incentive Designer** (Phase 2): How do we incentivize traders to submit payout verification data? What prevents gaming of the submission system? How do we design the trust score algorithm?
- **Security Specialist** (Phase 2): What are the fraud vectors for submitted payout evidence? How do we prevent fake verifications? What's the threat model for a platform that rates financial firms?
- **Legal Advisor** (Phase 3): Could PropVerify be classified as a financial rating agency? What regulatory frameworks apply? What are the liability implications of publishing firm scores and rule clarity assessments?
- **Growth Lead** (Phase 4): How do we solve the cold start problem? What's the pre-launch data collection strategy? How do we reach Nigerian and Indian traders?
- **Data Analyst** (Phase 2+): What's the minimum sample size per firm for a statistically meaningful trust score? How do we detect and handle selection bias in trader-submitted data?

---

## Summary of Phase 1 Challenge Outcomes

| Challenge | Source | Accepted? | Action Taken |
|---|---|---|---|
| Market size is $12-20B, not $2B+ | Domain Expert | Yes | Corrected |
| "Alex" persona is aspirational fiction | Domain Expert + UX Designer | Yes | Replaced with behavioral segmentation (Evaluators/Monitors) |
| VeritasChain, Payout Junction, TheTrustedProp missing from competition | Domain Expert | Yes | Added to competitive analysis |
| Moment of magic is segment-specific, not one-size-fits-all | UX Designer | Yes | Redesigned with per-segment moments |
| Rule comparison engine is the real hook, not payout verification | Domain Expert | Yes | Repositioned as Day One product |
| "Day one" product must work without firm cooperation | Domain Expert | Yes | Added Day One / Day Two phasing |
| 10-20% loss claim is ungrounded — defensible estimate is ~10% | Data Analyst | Yes | Corrected with caveat |
| $1,200-$3,000/year applies only to top 35% of spenders | Data Analyst | Yes | Added segment context, median spend |
| A9 (sell shovels) risk should be Medium, not Low | Domain Expert + Data Analyst | Yes | Upgraded to Medium with mitigation |
| B2B revenue creates conflict of interest | UX Designer | Yes | Added architectural safeguards and new assumption A11 |
| Minimum viable data set is undefined | UX Designer | Yes | Added assumption A12 with ~600 payout target |
| Emerging markets should be core, not a footnote | Domain Expert | Yes | Elevated to Target Audience section |
| 10x claims are marketing, not analysis | Domain Expert | Yes | Rewritten with specific mechanisms |
| "No credible neutral party" claim is outdated | Domain Expert | Yes | Rewritten to acknowledge existing players |
