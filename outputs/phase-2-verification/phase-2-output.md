# Phase 2 Output: Verification & Incentive Design — Consolidated

**Status**: Final (all agents converged)
**Deliverables**:
- `deliverables/technical-architecture.md` (Systems Architect, v1.1)
- `deliverables/incentive-design.md` (Incentive Designer, v2.0)
- `deliverables/security-assessment.md` (Security Specialist, v1.0)
- `deliverables/domain-validation.md` (Domain Expert, v1.0)
- `deliverables/monitoring-specs.md` (Data Analyst, v1.0)
- `debate-log.md` (challenge/revision record)

---

## 1. Architecture Overview

PropVerify is built as a **modular monolith** (ADR-001) with Next.js SSG frontend (<200KB core pages for emerging market users) and PostgreSQL backend with three-schema isolation.

### Key Architecture Decisions

| ADR | Decision | Rationale |
|---|---|---|
| ADR-001 | Modular monolith | Faster iteration at startup scale; clear module boundaries enable future decomposition |
| ADR-002 | PostgreSQL primary | Relational data model, JSONB for semi-structured data, native row-level security for firewall |
| ADR-003 | Trust firewall via DB schema isolation | Three schemas (public, trust, b2b) with separate PostgreSQL roles. Trust Score Service cannot read B2B data. B2B service cannot modify trust scores. Automated CI tests verify isolation. |
| ADR-004 | LLM-assisted rule extraction | 60% automation with mandatory human review. 1 FTE content ops required from launch. |
| ADR-005 | Next.js with SSG | Static generation for core pages ensures <200KB page weight and CDN-served performance for emerging markets |

### System Components

```
Clients → CDN (Cloudflare) → Dual API Gateways (Public + B2B)
  → 6 Application Services:
    - Rule Engine Service (Day One)
    - Verification Service (Day Two)
    - Firm Profiles Service
    - Trust Score Service (ISOLATED — read-only on public data, no B2B access)
    - Monitoring Service
    - B2B Analytics Service
  → Data Layer:
    - Primary DB (public schema): firms, rules, payouts, users, verifications
    - Trust DB (trust schema): trust_scores, score_history, audit_log
    - B2B DB (b2b schema): subscriptions, billing, enhanced_listings
```

### Infrastructure Costs

| Scale | Monthly Cost | Notes |
|---|---|---|
| Launch (0-50K users) | $215-$380 | VMs/Vercel + Neon/RDS + Redis + R2 + monitoring |
| Growth (50K-500K users) | $1,200-$2,800 | Scaled compute, dedicated DB, queue system |
| Scale (500K-5M users) | $5,500-$11,000 | Multi-region, read replicas, dedicated search |

---

## 2. Trust Score Design

### Per-Firm Phase Transition Model

Trust scores adapt per firm based on available data. This resolved the initial discrepancy between Day One weights (based on public data) and Day Two weights (based on verified payouts).

**Phase A — Day One** (<20 Tier 2+ payout reports):

| Component | Weight | Source |
|---|---|---|
| Rule Clarity | 40% | LLM-extracted + human-reviewed rule analysis |
| Community Rating | 30% | User-submitted reviews (verified identity) |
| Firm Transparency | 20% | Whether firm publishes key data |
| Firm Longevity | 10% | Operating history + regulatory status |

**Phase B — Transition** (20-49 Tier 2+ reports): Linear blend from A → C. "Provisional" label displayed.

**Phase C — Day Two** (50+ Tier 2+ reports):

| Component | Weight | Source |
|---|---|---|
| Payout Reliability | 40% | Verified payout reports (rolling 90-day window) |
| Rule Clarity | 25% | Same as Phase A |
| Operational Stability | 20% | Firm age, platform diversity, payout trends, regulatory status |
| Support & Communication | 15% | Community-reported ratings (rolling 90-day window) |

### Computation Architecture

- **Schedule**: Every 6 hours (Day One), every 1 hour (Day Two)
- **Process**: Collect inputs → Compute component scores → Weighted average → Compare with previous → Manual review if Δ > 2.0 → Publish
- **Velocity limit**: Maximum 1.0 point change per 7-day window (prevents burst manipulation)
- **Audit**: Input hash (SHA-256) logged per computation. Published methodology. Algorithm versioning.

### Statistical Confidence

| Data Level | CI Width (95%) | Display |
|---|---|---|
| <5 reports | — | "No verified data" — no score |
| 5-19 reports | — | Raw reports only, no computed score |
| 20-49 reports | ~33 points | "Provisional" + wide CI |
| 50-99 reports | ~21 points | Score + moderate CI |
| 100+ reports | ~14 points | Score + narrow CI |
| 200+ reports | ~9 points | "High Confidence" |

**Key finding**: Most firms will NOT reach 50 reports in Year 1. The Day One rule comparison engine is essential for user retention while payout data accumulates.

---

## 3. Verification Pipeline

### Evidence Tiers

| Tier | Type | Weight | Feasibility | Coverage |
|---|---|---|---|---|
| Tier 1 | Self-Reported (text only) | 0.2x | Very high | All firms |
| Tier 2 | Screenshot-Verified | 0.5x | High (degrading — AI fakes within 12-18 months) | All firms |
| Tier 3 | Document-Verified (bank statement) | 1.0x | High but higher friction | All firms |
| Tier 4 | API/Crypto-Verified | 2.0x | Partial — see coverage below | ~65-80% of firms by platform |

### API Verification Coverage (Domain Expert validated)

| Platform | Coverage | PropVerify Integration |
|---|---|---|
| cTrader | ~25-30% of firms | **High** — full OAuth API, prioritize |
| MetaTrader via MetaApi | ~40-50% of firms | **Medium** — third-party dependency risk |
| Blockchain TX | ~15-20% of payouts | **High** — immutable, fraud-resistant, prioritize |
| DXtrade / Match-Trader | ~20-25% of firms | **Low** — no external API |

**Net reality**: API-verified data will represent a minority of submissions for at least 12 months. Only 15-25% of eligible traders will connect their accounts. Screenshots remain primary evidence for 2-3 years.

### Verification Pipeline Flow

```
Submission → Automated Checks (metadata, EXIF, pixel analysis, duplicate detection)
  → fraud_score < 0.3: Auto-approve (target: 60-80% of submissions)
  → fraud_score 0.3-0.7: Manual review queue (<48h SLA)
  → fraud_score > 0.7: Reject with explanation
  → Cross-reference against firm's aggregate data
  → Write verified record → Trigger async trust score recomputation
```

---

## 4. Incentive System

### Core Mechanisms

1. **Verified Contributor Status**: Traders who submit 1+ Tier 2+ report earn a badge displayed on all reviews. Status incentive (credibility, not monetary). Designed for Kofi (altruistic warning) and Marcus (verified track record + monitoring dashboard).

2. **Cross-Referencing Pipeline**: No submission taken at face value. Every data point cross-referenced against aggregate. Trimmed mean (exclude top/bottom 10%). Anomaly detection: 7-day volume > 3x rolling 90-day average → hold queue.

3. **Monitoring Value Loop**: Ongoing intelligence for Marcus persona. API auto-submission → richer aggregate data → better monitoring → more API connections. Self-reinforcing for the revenue segment.

4. **Graduated Access Model**: Free tier sees basic firm profiles + Day One rule comparison. Verified Contributors unlock premium data (detailed payout breakdowns, early warning signals). Paid subscribers ($9.99-$24.99/mo) unlock full monitoring + alerts.

### Cold Start Bootstrap

| Channel | Budget | Expected Reports | Cost/Report |
|---|---|---|---|
| Community outreach (Discord/Reddit/Telegram) | $8-12K | 200-300 | $30-60 |
| Influencer partnerships (micro-influencers) | $3-5K | 100-150 | $25-50 |
| Landing page + paid social | $5-10K | 80-150 | $50-125 |
| Crypto payout-specific outreach | $2-3K | 50-100 | $25-40 |
| **Total** | **$18-30K** | **430-700** | **$35-70** |

**Critical**: Must enforce per-firm distribution — at least 20 reports for each of top 20 firms, not just 600 total.

### What Tokens Were Rejected

Incentive Designer explicitly rejected token-based incentives. Rationale:
- Reduces attack surface (no token manipulation, no wash trading)
- Avoids securities regulation risk (Phase 3 confirms this was the right call)
- Simpler system = easier to audit, harder to game
- Status incentives (Verified Contributor) are more durable than monetary incentives

---

## 5. Security Assessment

### Top Threats

| Rank | Threat | Likelihood × Impact | Mitigation |
|---|---|---|---|
| 1 | Fabricated payout screenshots | 25 | Automated metadata/pixel analysis + manual review + tiered confidence |
| 2 | Sybil factory (coordinated fake accounts) | 25 | IP/device clustering + behavioral analysis + source diversity requirements |
| 3 | Deepfake evidence | 20 | Confidence tiering (screenshots at 0.5x); API verification as strategic goal |
| 4 | Identity fraud | 16 | Progressive verification (4 tiers); emerging market mitigations |
| 5 | Trust score gaming by firms | High | Published methodology + randomized audits + velocity limits |
| 6 | Legal retaliation from hostile firms | High | Factual content, press-freedom jurisdiction, legal defense fund |
| 7 | Insider threat (B2B corrupting scores) | High | Schema isolation + automated correlation monitoring + annual audit |

### B2B Firewall Audit

Seven breach vectors identified and mitigated:

| Vector | Severity | Mitigation |
|---|---|---|
| Verification-as-proxy | **CRITICAL** | **RESOLVED**: Free self-service verification path for all firms |
| Organizational pressure | High | Written policy + automated correlation monitoring |
| Gradual erosion | High | Annual external audit + monthly correlation test |
| Feature flag correlation | High | Trust Score Service has no access to feature flags |
| Shared database | High | Schema isolation at launch; physical separation at $50K/mo B2B |
| Implicit signals | Medium | Normalize engagement metrics against profile completeness |
| Shared firm ID namespace | Medium | Audit cross-context queries; accept risk with access controls |

### Security Roadmap

| Phase | Budget | Controls |
|---|---|---|
| Pre-Launch | $200-800/mo | Cloudflare WAF/DDoS, rate limiting, OWASP basics, basic evidence checks |
| Day One | $500-1,500/mo | Email verification, image metadata analysis, anomaly detection v1 |
| Day Two | $2,000-5,000/mo | Progressive identity verification, API evidence pipeline, fraud ML model |
| Scale | $8,000-15,000/mo + FTE | Dedicated security hire, advanced fraud detection, external audit |

---

## 6. Rule Engine Design

### Feasibility (Domain Expert validated)

| Rule Tier | Examples | LLM Accuracy | % of Rules |
|---|---|---|---|
| Tier A: Standardized | Max drawdown %, profit split, fee | 85-90% | ~60% |
| Tier B: Semi-Standard | Trailing drawdown variants, news restrictions | 50-65% | ~25% |
| Tier C: Idiosyncratic | Expert review clauses, lot scaling, EA policies | 30-40% | ~15% |

**Overall**: ~60% of rule normalization can be automated. 40% requires human editorial judgment. Need **1 FTE content operations from launch** (not fractional).

**Highest-value feature**: Trailing drawdown variant detection. At least 4 distinct implementations exist across firms, and most firms don't clearly specify which variant they use. This is the #1 confusion point for traders and PropVerify's most immediate differentiation.

**Change detection**: Daily web scraping with LLM diff-based review. Stealth changes (rules changed without announcement) are the highest-value detection — "killer app" for the rule engine.

---

## 7. Monitoring Framework

### Five Internal Dashboards

1. **Verification Operations**: Queue depth, submission volume, auto-approval rate, processing latency, FPR/FNR tracking
2. **Trust Score Health**: Score distribution, stability heatmap, component contribution, data confidence, phase distribution
3. **Gaming & Integrity**: Anomaly scores per firm, alert cascade activity, Sybil indicators, B2B correlation gauge
4. **Cold Start & Growth**: Progress to 600 counter, reports by channel, firm coverage map, cost per report
5. **Incentive System Health**: Contributor conversion funnel, submission rate by persona, VC retention curve, evidence tier migration

### Anomaly Detection

Criteria defined for all 7 gaming vectors:
- Astroturfing: Account age clustering + timing clustering + metadata similarity + single-firm concentration + behavioral homogeneity
- Sybil: IP/device reuse + negative burst + evidence-free claims + creation timing
- Algorithm gaming: Systematic probing + post-update spikes + score-optimized submissions
- Brigading: Referrer concentration + social mention spike + velocity post-campaign
- Insider: Manual overrides + code changes + cross-schema queries + access correlation
- Fake firms: Rapid score growth + limited external footprint + contributor overlap
- Affiliate sabotage: System-wide noise + quality degradation + coordinated negative sentiment

**Alerting cascade**: 4 levels (LOW → informational; MEDIUM → 24h investigation; HIGH → 4h intervention with score holds; CRITICAL → system freeze + CEO alert).

### Key Monitoring Finding

B2B payment correlation is the **single most important integrity metric**. Monthly statistical test: Pearson correlation between `is_b2b_customer` and `30-day score change`. Alert threshold: correlation > 0.15 or p-value < 0.10. Published in quarterly transparency reports.

---

## 8. Decisions Made in Phase 2

1. **Per-firm phase transition** for trust score weights (Day One vs. Day Two weights adapt per firm based on data)
2. **Free self-service verification** for all firms (paid verification is convenience, not gating)
3. **Schema-based DB isolation** at launch with upgrade path to physical separation
4. **No tokens** — simple reputation system (Verified Contributor badges)
5. **Three-tier evidence weighting** (0.2x, 0.5x/1.0x, 2.0x) with API/crypto as strategic goal
6. **1 FTE content operations** required from launch for rule normalization
7. **Blockchain TX verification** prioritized alongside cTrader API as high-quality channels
8. **Per-firm cold start targets** (20 reports per top 20 firms, not just 600 total)
9. **Confidence intervals displayed** alongside all trust scores
10. **`monitoring_reader` cross-schema role** as the sole firewall exception for B2B correlation monitoring

---

## 9. Top Risks Carried Forward

### #1 Risk: B2B Revenue Ceiling
Domain Expert estimates $295K-$1.17M Year 3 B2B revenue — below Phase 1 base case of $2.8M. PropVerify must be viable on B2C alone. **Action**: Phase 4 must stress-test B2C revenue scenarios independently.

### #2 Risk: Screenshot Evidence Degradation
AI-generated screenshots becoming indistinguishable from real within 12-18 months. API coverage limited to ~30% of firms natively. **Action**: Accelerate blockchain TX and cTrader API integration; monitor FPR quarterly.

### #3 Risk: Cold Start Data Distribution
600 reports total is meaningless without coverage across 20+ firms. Natural recruitment skews toward popular firms. **Action**: Phase 4 must design firm-specific recruitment tactics.

### #4 Risk: Score Manipulation at Low N
Firms with <50 reports are manipulable at $500-1,500. **Action**: Source diversity requirements + "Provisional" labels + inverse anomaly detection sensitivity.

---

## 10. Open Questions for Phase 3

1. **Legal Advisor**: Does PropVerify's trust score create liability if a high-scored firm later collapses? What disclaimers and corporate structure limit exposure?
2. **Legal Advisor**: Does scraping firm websites for rule data create legal exposure (ToS violations, CFAA)?
3. **Legal Advisor**: What data protection obligations exist for trader-submitted bank statements and payout evidence (GDPR, CCPA)?
4. **Legal Advisor**: Does the B2B model (selling analytics to firms while rating them) trigger any regulatory classification?
5. **Legal Advisor**: Does the Verified Contributor system create employment or independent contractor classification risks?
6. **Security Specialist → Legal Advisor**: Align security controls with KYC/AML requirements and data breach notification obligations.

---

*Phase 2 complete. All agents converged. Forwarding to Phase 3: Legal & Risk Assessment.*
