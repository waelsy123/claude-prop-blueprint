# PropVerify — Blueprint Pitch

**Date**: February 2026
**Status**: Final — produced through multi-agent debate pipeline (8 specialized agents, 4 phases, 30+ cross-challenges resolved)

---

## Executive Summary

*See `executive-summary.md` for the standalone 2-page version.*

PropVerify is a data-driven trust and intelligence platform for the funded prop trading industry — a $12-20B global market with 300-400 firms and 2-4M annual participants. The industry suffers from severe information asymmetry: every review site is compromised by affiliate commissions, and traders lose an estimated $200-500M annually to firms that fail to honor payouts.

PropVerify is not a prop firm. It is the verification and comparison layer — "Consumer Reports for prop firms." It launches with a rule comparison engine built from public data (no firm cooperation needed), then adds verified payout tracking as a community-powered data moat.

**The opportunity**: 6-18 month competitive window before incumbents add verification features. First mover with rigorous, algorithmic verification captures a market position that becomes harder to displace as data accumulates.

**The ask**: $300K-$500K seed round to fund 4-6 month pre-launch period, legal setup, and first 12 months of operation.

**Revenue targets**: $4K MRR by Month 3, $20K MRR by Month 6, $60K MRR by Month 12 (aspirational; base case is $18-25K MRR by Month 12).

---

## 1. Problem & Opportunity

### The Problem

The funded prop trading industry has exploded to $12-20B globally, but traders face a trust crisis:

- **Every information source is compromised.** Review sites rank firms by affiliate commission rate. YouTube reviews are sponsored. Discord communities are fragmented and anecdotal. Trustpilot reviews are gamed.
- **The cost of bad decisions is significant.** Individual traders spend $200-$600 per challenge attempt. Approximately 10% of total challenge fee spending (~$200-500M annually) goes to firms that ultimately fail to honor payouts.
- **The stakes justify a dedicated solution.** Unlike restaurant reviews ($30 risk), prop firm decisions involve hundreds of dollars per attempt plus weeks of disciplined trading effort.

### The Market

| Metric | Estimate | Confidence |
|---|---|---|
| TAM (annual participants globally) | 2-4M | Medium |
| SAM (would use a free verification tool) | 800K-1M | Medium |
| Bear SAM (would pay or contribute data) | 200K-400K | Medium-Low |
| Industry revenue | $1.4-5B in challenge fees annually | Medium |
| Active firms | 300-400 (down from 400-500 pre-2024) | High |
| Key geographies | Nigeria, India, SE Asia (fastest growing); US, UK, UAE (highest spend) | High |

**Market sizing methodology**: Bottom-up triangulation from FTMO 2023 financials ($213M revenue), FPFX Tech data (platform-level metrics), CFTC filings, and Bloomberg industry reports.

### Timing

The window is open but closing:
- **Competitive window**: 3-6 months before incumbents add superficial "verified" labels. 12-18 months before genuine verification becomes table stakes.
- **Regulatory window**: 18-36 months before mandatory transparency requirements (FCA leading, CFTC following).
- **The race is against incumbents, not regulators.** PropFirmMatch (6,000+ reviews, strong SEO) is the primary competitive threat. Speed to market with the Day One product matters more than building the perfect verification system.

---

## 2. Solution & Value Proposition

### What PropVerify Is

A data-driven trust and intelligence platform that:
1. **Normalizes and compares** prop firm rules across 50-100 firms using standardized taxonomy
2. **Collects and verifies** trader-submitted payout evidence through multi-tier verification
3. **Computes algorithmic trust scores** based on verified data, published methodology
4. **Monitors** firms for rule changes, payout delays, and stability signals

### What PropVerify Is Not

- Not a prop firm
- Not a financial advisor
- Not an affiliate review site
- Not a token/crypto project
- Not a social network

### Day One vs. Day Two

| | Day One (Launch) | Day Two (Month 6-12) |
|---|---|---|
| Core feature | Rule comparison engine | Verified payout tracking + monitoring |
| Data source | Public firm rules, LLM-normalized | API verification + trader evidence |
| Firm cooperation | Not required | Partially (earned through demand) |
| Cold start problem | None — rules are public | Yes — needs 600+ verified payouts |
| Primary persona | Jessica (comparison), Kofi (clarity) | Kofi (verification), Marcus (monitoring) |

**The rule comparison engine is the launch wedge. Verified payout data is the moat built over time.**

### The Moat

PropVerify's defensibility compounds over time:
1. **Data network effects**: Each verified payout makes trust scores more accurate, attracting more traders, generating more data
2. **Switching costs**: Traders who have contributed data and built Verified Contributor reputation are invested in the platform
3. **SEO compound interest**: Structured comparison data produces richer search results, building organic traffic over time
4. **Trust capital**: Trust is earned slowly and lost quickly — a late entrant cannot buy the years of accuracy PropVerify accumulates

---

## 3. Target Audience

### Behavioral Segmentation

| Segment | % of Users | Persona | Behavior | Value to PropVerify |
|---|---|---|---|---|
| Evaluators — Newcomers | ~50% | Jessica (Texas) | Researching first challenge, paralyzed by options | SEO traffic, B2B metric |
| Evaluators — Burned Veterans | ~20% | Kofi (Ghana) | Lost money, deeply skeptical, wants hard proof | Cold start data, trust ambassadors |
| Monitors — Scaling Professionals | ~30% | Marcus (London) | Multi-account, needs ongoing intelligence | Subscription revenue, API flywheel |

**Critical insight**: Jessica is traffic, not a recurring user. The business must be viable on the Monitor segment alone. 98% of funded traders churn within 6 months — PropVerify must capture value in months 1-2.

### Geographic Priority

Emerging markets (Nigeria, India, SE Asia) are the core audience, not an afterthought:
- Fastest-growing prop firm markets with highest scam exposure
- Mobile-first, low-bandwidth design requirement (<200KB pages)
- Telegram-native communities (not Discord)
- Local identity document support and mobile money readiness

---

## 4. Competitive Landscape

| Competitor | Threat | Key Concern | PropVerify Advantage |
|---|---|---|---|
| **PropFirmMatch** | HIGH | 6,000+ reviews, strong SEO, can add verification in 3-6 months | Structured data > unstructured reviews; verification rigor |
| **TheTrustedProp** | HIGH | Already has "neutral" positioning and trust badges | Algorithmic, published methodology vs. editorial badges |
| **Payout Junction** | MEDIUM | Direct overlap with payout tracking | Broader scope (rules + payouts + monitoring) |
| **VeritasChain (VCP)** | MEDIUM (long-term) | Cryptographic audit protocol, technically impressive | Pre-revenue, pre-adoption; monitor and evaluate |
| **FTMO self-verification** | MEDIUM | OANDA acquisition enables transparent records | One firm's transparency vs. cross-industry comparison |
| **Regulators** | LOW-MEDIUM | Mandatory transparency could reduce need | 18-36 month timeline; PropVerify provides value beyond compliance |

**The most dangerous competitive scenario**: Normalization of "verified" labels across all review sites without genuine verification methodology. PropVerify must clearly communicate what verification means (multi-tier evidence, algorithmic scoring, published methodology) vs. competitors' checkbox verification.

---

## 5. Product Design

### 5.1 User Experience

**Core principle: Value before walls.** Users experience the full rule comparison engine before any signup prompt. Registration is prompted only after the aha moment.

**Three distinct onboarding flows**:
- **Jessica**: Google search → comparison page → filter by criteria → side-by-side view → save comparison → signup
- **Kofi**: Firm search → firm profile → view verified data → submit payout evidence → Verified Contributor badge
- **Marcus**: Dashboard → select firms to monitor → connect API → receive alerts → ongoing monitoring

**Activation metrics**:
- Day One: Saved Comparison Rate (30-40% target)
- Day Two: Verified Payout Submission Rate (5-8% target)

### 5.2 Verification System

**Three-tier evidence weighting**:

| Tier | Type | Weight | Coverage |
|---|---|---|---|
| Tier 1 | Self-Reported (text) | 0.2x | All firms |
| Tier 2 | Screenshot/Document-Verified | 0.5x-1.0x | All firms |
| Tier 3 | API/Blockchain-Verified | 2.0x | ~30% of firms (cTrader, MetaApi, blockchain TX) |

**Verification pipeline**: Submission → automated fraud checks (metadata, EXIF, duplicate detection) → auto-approve if score <0.3 (target 60-80%) → manual review if 0.3-0.7 → cross-reference against aggregate → write verified record → trigger trust score recomputation.

**Key reality**: API verification will represent a minority of submissions for at least 12 months. Screenshots remain primary evidence for 2-3 years, with degradation risk from AI-generated fakes.

### 5.3 Trust Score Design

**Per-firm phase transition model**: Weights adapt per firm based on available data.

- **Phase A** (<20 Tier 2+ reports): Rule Clarity 40%, Community 30%, Transparency 20%, Longevity 10%
- **Phase B** (20-49 reports): Linear blend from A to C. "Provisional" label displayed.
- **Phase C** (50+ reports): Payout Reliability 40%, Rule Clarity 25%, Operational Stability 20%, Support 15%

**Anti-manipulation measures**: Velocity limit (max 1.0 point change per 7 days), source diversity requirement (10+ distinct contributors), trimmed mean scoring, published methodology with input hashing, automated B2B payment correlation monitoring (monthly).

### 5.4 Incentive Design

- **Verified Contributor badges**: Status incentive for data submission. Permanent badge on all reviews/comments.
- **Graduated access**: Free tier → Verified Contributor unlocks premium data → Pro/Elite subscription ($9.99/$24.99/mo) unlocks full monitoring.
- **Free first month Pro** for Verified Contributors (try-before-you-buy conversion).
- **No tokens**: Explicitly rejected. Reduces attack surface, avoids securities regulation, simplifies system.

---

## 6. Technical Architecture

### System Overview

```
Clients → CDN (Cloudflare) → Dual API Gateways (Public + B2B)
  → Application Services:
    - Rule Engine Service (Day One)
    - Verification Service (Day Two)
    - Firm Profiles Service
    - Trust Score Service (ISOLATED)
    - Monitoring Service
    - B2B Analytics Service
  → Data Layer (PostgreSQL, 3-schema isolation):
    - Public schema: firms, rules, users, verifications
    - Trust schema: trust_scores, score_history, audit_log
    - B2B schema: subscriptions, billing, enhanced_listings
```

### Key Architecture Decisions

| Decision | Rationale |
|---|---|
| Modular monolith | Faster iteration; clear boundaries for future decomposition |
| PostgreSQL with 3-schema isolation | Trust firewall enforced at database level; cost-effective |
| LLM-assisted rule extraction | ~60% automation with mandatory human review |
| Next.js with SSG | <200KB pages for emerging markets; CDN-served |
| Free self-service verification | All firms can verify for free; paid verification is convenience only |

### B2B Firewall

The trust score computation system **literally cannot access** B2B payment data:
- Separate PostgreSQL schemas with separate database roles
- Automated CI tests verify cross-schema isolation
- Monthly B2B payment correlation monitoring (the sole cross-schema exception via `monitoring_reader` role)
- Migration to physically separate databases when B2B revenue exceeds $50K/month

### Infrastructure Costs

| Scale | Monthly Cost |
|---|---|
| Launch (0-50K users) | $215-380 |
| Growth (50K-500K users) | $1,200-2,800 |
| Scale (500K-5M users) | $5,500-11,000 |

---

## 7. Security & Risk Management

### Top Threats

| Threat | Severity | Mitigation |
|---|---|---|
| Fabricated evidence (screenshots) | HIGH | Automated metadata analysis + manual review + tiered confidence |
| Sybil factory (fake accounts) | HIGH | IP/device clustering + source diversity requirements |
| AI-generated evidence | HIGH (increasing) | API verification prioritized; screenshots weighted lower over time |
| Trust score gaming by firms | HIGH | Published methodology + randomized audits + velocity limits |
| Legal retaliation from hostile firms | HIGH | US incorporation + SPEECH Act + factual content + defense reserve |
| B2B firewall breach | MEDIUM | Schema isolation + automated correlation monitoring |

### Security Roadmap

| Phase | Monthly Cost | Key Controls |
|---|---|---|
| Pre-Launch | $200-800 | WAF, rate limiting, OWASP basics |
| Day One | $500-1,500 | Email verification, metadata analysis, anomaly detection v1 |
| Day Two | $2,000-5,000 | Progressive identity verification, API pipeline, fraud ML |
| Scale | $8,000-15,000 + FTE | Dedicated security hire, advanced detection, external audit |

### Gaming Vector Analysis

Seven gaming vectors analyzed with specific countermeasures:
1. **Astroturfing** by firms (most profitable attack): account clustering detection, source diversity
2. **Sybil networks**: device/IP reuse detection, behavioral homogeneity flags
3. **Revenge reviews**: cross-reference against aggregate, trimmed mean scoring
4. **Algorithm gaming**: randomized audit overlay, anti-probing measures
5. **Bribery/corruption**: B2B firewall + automated correlation monitoring
6. **Data poisoning (fake firms)**: external signal monitoring, contributor overlap detection
7. **Insider threat**: schema isolation + audit logging + access controls

---

## 8. Legal & Compliance

### Classification

PropVerify is classified as a **consumer information and review platform** — analogous to Consumer Reports. This activates:
- Section 230 (user content protection)
- First Amendment (published scores as protected opinion)
- Non-applicability of NRSRO/CRA financial rating regulations

### Top Legal Risks

| Risk | Severity | Mitigation | Cost |
|---|---|---|---|
| UK/UAE defamation | Showstopper (resolvable) | Factual content + US incorporation + defense reserve | $10-25K + $50-100K reserve |
| GDPR for bank statements | Showstopper (resolvable) | Extract-and-delete pipeline (30-day deletion) | $15-30K |
| Trader NDA clauses (tortious interference) | Material | ToS disclaimer + anonymous submission + voluntary-only data | $3-8K |
| FTC challenge to marketing claims | Material | "Data-driven" not "neutral"; substantiate all claims | $5-10K |
| Web scraping C&D | Material | Public data only + robots.txt + manual fallback | $3-8K |

### Corporate Structure

- **Launch**: Delaware C-Corp (strongest Section 230 + First Amendment + venture-standard)
- **Scale**: Add EU subsidiary (Ireland) for data localization and local contracting

### Compliance Budget

| Phase | One-Time | Ongoing |
|---|---|---|
| Pre-Launch | $35K-82K | $7-20K/yr |
| Through Year 2 | $133K-314K total | $52-135K/yr |

### Product Impact

Marketing language: "data-driven" (not "neutral"), "architecturally separated" (not "independent"). UAE firm coverage delayed until legal opinion obtained. Extract-and-delete pipeline for bank statements. Inline disclaimers on all trust scores. **No features removed** — all Phase 1-2 product decisions survive legal review.

---

## 9. Go-to-Market Strategy

### Channel Strategy

| Priority | Channel | CAC | Focus |
|---|---|---|---|
| P0 | SEO (comparison content) | $2-5 | Jessica: long-tail comparison queries |
| P0 | Trading communities (Discord/Telegram) | $15-25 | Kofi/Marcus: cold start data + trust |
| P1 | YouTube partnerships (mid-tier creators) | $8-20 | Jessica/Kofi: reach + credibility |
| P1 | X/Twitter organic | $0-3 | Industry events, data threads |
| P2 | Google Ads | $15-40 | Jessica: branded + comparison queries |
| REJECT | Affiliate networks | — | Contradicts core positioning |

### Launch Sequence

1. **Pre-launch (4-6 months)**: 600 verified payouts across 20 firms, 2,000+ waitlist, SEO foundation, 5 creator relationships. Budget: $25-35K.
2. **Day One (Month 0-1)**: Rule comparison engine live. Email waitlist, YouTube launches, community announcements. Budget: $5K/mo.
3. **Validation (Month 1-3)**: 15K signups, validate activation metrics. Test channels. Budget: $5K/mo.
4. **Scale decision (Month 3)**: Review leading indicators. Scale to $15K/mo if positive.
5. **Day Two (Month 6-9)**: Verified payouts live, monitoring dashboard, B2B outreach. Budget: $15K/mo.

### Community Strategy

- **Discord**: Western traders (US/UK/EU). Start with 5 channels max.
- **Telegram**: Emerging market traders (Nigeria/India/SEA). Regional pods.
- **Flywheel**: Trader submits data → earns Verified Contributor badge → badge visible in community → others discover PropVerify → new submissions.
- **Crisis protocol**: Firm collapse → freeze score with "Under Review" → collect data → publish factual timeline → update score.

---

## 10. Metrics & Success Criteria

### AARRR Framework

| Stage | Metric | M1 | M3 | M6 | M12 |
|---|---|---|---|---|---|
| Awareness | Organic impressions | 15K | 100K | 500K | 2M |
| Acquisition | Signups | 5,000 | 15,000 | 35,000 | 80,000 |
| Activation | Saved Comparison Rate | 25% | 30% | 35% | 35% |
| Retention | D30 retention (all) | 8% | 10% | 12% | 14% |
| Revenue | MRR | $600 | $4K | $20K | $60K* |
| Referral | Viral coefficient | 0.05 | 0.10 | 0.15 | 0.20 |

*$60K MRR at M12 is aspirational. Math-derived base case: $18-25K MRR.

### Leading Indicators

| Indicator | Threshold | Action if Below |
|---|---|---|
| Weekly payout submissions | >30/week by M3 | Increase contributor recruitment |
| Comparison-to-signup rate | >20% | Improve comparison tool UX |
| Marcus segment D30 retention | >40% | Review monitoring value prop |
| B2B inbound inquiries | >3/month by M6 | Review B2B messaging |

### Product-Market Fit Signal

**Primary PMF metric**: Verified Payout Submission Rate (Day Two). If >5% of registered users submit payout data within 30 days, the data flywheel is spinning.

**Day One PMF proxy**: Saved Comparison Rate. If >30% of registered users save a comparison, the rule engine delivers sufficient value to retain users while payout data accumulates.

---

## 11. Roadmap

### Phased Execution

| Phase | Timeline | Milestone | Dependencies | Budget |
|---|---|---|---|---|
| **Legal Setup** | Month -6 to -4 | Delaware C-Corp, ToS, Privacy Policy, E&O insurance | Seed funding | $35-82K |
| **Cold Start** | Month -6 to -1 | 600 verified payouts across 20 firms | Community outreach | $25-35K |
| **Pre-Launch** | Month -3 to 0 | Rule engine for 50+ firms, SEO pages, 2K waitlist | 1 FTE content ops | $15-25K |
| **Day One Launch** | Month 0 | Rule comparison engine live | — | $5K/mo |
| **Validation** | Month 1-3 | 15K signups, validate activation metrics | — | $5K/mo |
| **Scale Decision** | Month 3 | Go/no-go on growth spend increase | PMF signals | — |
| **Day Two Build** | Month 3-6 | Verification pipeline, monitoring dashboard | Engineering | $15K/mo |
| **Day Two Launch** | Month 6-9 | Verified payouts live, B2B outreach | 600+ payouts | $15K/mo |
| **B2B Sales** | Month 6-12 | First paying firm clients | Day Two live | — |
| **Scale** | Month 9-12 | 80K users, $18-60K MRR | PMF confirmed | $15-50K/mo |

### Critical Path

```
Seed Funding
  → Legal Setup (parallel) + Cold Start Data Collection (parallel)
    → Rule Engine Build (parallel with above)
      → Day One Launch
        → Validate PMF (3 months)
          → Day Two Build (if PMF positive)
            → Day Two Launch
              → B2B Sales + Scale
```

**Binding constraint**: Cold start data collection (4-6 months). Everything else can proceed in parallel.

---

## 12. Financial Model

### Revenue Streams

| Stream | Pricing | Year 1 | Year 3 (Base) | Year 3 (Bear) |
|---|---|---|---|---|
| B2C Pro ($9.99/mo) | $120/yr | $50K | $1.8M | $800K |
| B2C Elite ($24.99/mo) | $300/yr | $15K | $600K | $200K |
| B2B Firm Analytics | $2-10K/yr | $20K | $800K | $200K |
| B2B Verification | $5-25K/yr | $0 | $400K | $100K |
| B2B Enhanced Listing | $1-5K/yr | $5K | $200K | $50K |
| **Total** | | **$90K** | **$3.8M** | **$1.35M** |

### Revenue Scenarios

| Scenario | Year 1 | Year 3 | Assessment |
|---|---|---|---|
| Bear | $90K | $2.5M | Lifestyle business |
| Base | $300K | $5.6M | Venture-relevant |
| Aggressive | $600K | $16M | Venture-scale |

**B2B is the swing variable**: Difference between 30 and 120 paying firms = ~$5M in Year 3 revenue. But B2B Year 3 revenue is likely $295K-$1.17M (Domain Expert estimate), significantly below the base case B2B projection.

### Unit Economics

| Metric | Estimate | Notes |
|---|---|---|
| Blended CAC | $4-6 | Organic-heavy; rises with paid channels |
| LTV (Pro) | $55-65 | 5-6 month retention, $9.99/mo |
| LTV (Elite) | $130-160 | 5-6 month retention, $24.99/mo |
| LTV:CAC | 10-30x | Strong, but driven by organic acquisition |
| Payback period | <1 month | First subscription payment |

### Cost Structure

| Category | Monthly (Launch) | Monthly (M12) |
|---|---|---|
| Infrastructure | $215-380 | $1,200-2,800 |
| Content Operations (1 FTE) | $5,000-8,000 | $5,000-8,000 |
| Growth Marketing | $5,000 | $15,000-50,000 |
| Security | $200-800 | $2,000-5,000 |
| Legal (ongoing) | $1,500-5,000 | $4,000-11,000 |
| **Total** | **$12K-19K** | **$27K-77K** |

### Sensitivity Analysis

| Variable | Impact on Year 3 Revenue |
|---|---|
| Paying firms (30 → 120) | +$5.1M |
| B2C conversion rate (+2 percentage points) | +$1.2M |
| Churn rate (-2 months avg lifetime) | -$800K |
| Industry contraction (50% TAM reduction) | -45% across all streams |

---

## 13. Team & Execution Requirements

### Minimum Viable Team (Launch)

| Role | Responsibility | Timing |
|---|---|---|
| **Founder / Product Lead** | Strategy, product, B2B sales, community | Day -6 |
| **Full-Stack Engineer** | Rule engine, verification pipeline, frontend | Day -3 |
| **Content Operations** (1 FTE) | Rule normalization, human review, LLM QA | Day -3 |
| **Community Manager** (part-time) | Discord/Telegram, cold start outreach | Day -4 |

### Key Hires (Post-Validation)

| Role | Trigger | Timing |
|---|---|---|
| Growth Marketing | PMF confirmed (Month 3) | Month 4-6 |
| Security Engineer | Day Two launch | Month 6-9 |
| B2B Sales | First inbound firm inquiries | Month 6-9 |
| Data Engineer | Scale (>100K users) | Month 9-12 |

---

## 14. What We Don't Know

### High-Uncertainty Assumptions

1. **Will traders submit payout data?** The entire Day Two product depends on voluntary data submission. 98% of funded traders churn within 6 months, and 60-70% of firms have NDA-style clauses. We don't know the real-world submission rate beyond cold outreach estimates (3-8%).

2. **Is B2B revenue achievable at scale?** The B2B model (selling analytics to firms while rating them) has no direct precedent. Domain Expert estimates $295K-$1.17M Year 3 — significantly below the base case. PropVerify may need to be viable on B2C alone.

3. **Can the rule comparison engine differentiate long-term?** The Day One product is replicable. PropFirmMatch could build a rule comparison feature in 3-6 months. Our advantage is verification rigor and data accumulation — but that only matters if Day Two succeeds.

4. **Will firms cooperate with API verification?** Post-MetaQuotes crackdown, API access is more restricted. API-verified data may represent <25% of submissions for years.

5. **Can screenshot verification remain credible?** AI-generated screenshots will become indistinguishable from real ones within 12-18 months. If API verification adoption is slow, PropVerify's evidence pipeline degrades.

6. **Is the $300-500K seed raise sufficient?** Total pre-revenue burn is $182K-$359K. With realistic cushion, $300K provides 2-4 months of post-launch runway. $500K provides 6-8 months. Getting to $20K MRR in 6 months is not guaranteed.

### What We Would Test First

1. **Landing page CTA**: "Submit your payout data" — measure signup and submission rates before building the full pipeline.
2. **Rule engine validation**: Build for 20 firms, show to 50 traders, measure NPS and willingness to pay.
3. **B2B willingness-to-pay**: Interview 10 prop firm operators about analytics products they'd purchase from a neutral platform.
4. **Creator partnership viability**: Approach 5 YouTube creators with the non-affiliate pitch. Measure interest and terms.

---

## 15. The Ask

### Funding

**Seed round: $300K-$500K**

| Use of Funds | Amount | % |
|---|---|---|
| Legal setup + defense reserve | $85K-180K | 35% |
| Cold start data collection | $25-35K | 8% |
| Product development (6 months) | $60-100K | 20% |
| Content operations (6 months) | $30-48K | 10% |
| Growth marketing (6 months) | $30-60K | 12% |
| Infrastructure + security | $5-10K | 2% |
| Working capital / buffer | $65-67K | 13% |

### What This Funding Buys

- Day One product live with 50+ firm rule comparison engine
- 600+ verified payouts across 20 firms (pre-launch data moat)
- Legal foundation (Delaware C-Corp, compliance, defense reserve)
- 3 months of post-launch runway to reach validation milestones
- SEO foundation, community channels, 5+ creator relationships
- Clear go/no-go decision point at Month 3

### Milestones That Unlock Next Steps

| Milestone | Timeline | Implication |
|---|---|---|
| 5,000+ signups | Month 1 | Market interest validated |
| 30% Saved Comparison Rate | Month 3 | Day One PMF confirmed |
| >30 payout submissions/week | Month 3 | Data flywheel starting |
| $4K MRR | Month 3 | Revenue model viable |
| First B2B inquiry | Month 6 | B2B hypothesis testable |

---

## Appendices

Detailed supporting material is contained in the phase deliverables:

- **A. Technical Architecture**: `outputs/phase-2-verification/deliverables/technical-architecture.md`
- **B. Incentive System Design**: `outputs/phase-2-verification/deliverables/incentive-design.md`
- **C. Security Assessment**: `outputs/phase-2-verification/deliverables/security-assessment.md`
- **D. Monitoring Specifications**: `outputs/phase-2-verification/deliverables/monitoring-specs.md`
- **E. Legal Assessment**: `outputs/phase-3-legal/deliverables/legal-assessment.md`
- **F. Growth Strategy**: `outputs/phase-4-growth/deliverables/growth-strategy.md`
- **G. Onboarding Design**: `outputs/phase-4-growth/deliverables/onboarding-design.md`
- **H. Domain Analysis**: `outputs/phase-1-vision/deliverables/domain-analysis.md`
- **I. Market Sizing**: `outputs/phase-1-vision/deliverables/market-sizing.md`
- **J. User Personas**: `outputs/phase-1-vision/deliverables/user-personas.md`
- **K. Debate Stream**: `outputs/debate-stream.md` (complete multi-agent deliberation record)
