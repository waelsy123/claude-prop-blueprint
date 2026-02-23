# Phase 2 Debate Log: Verification & Incentive Design

**Agents**: Systems Architect (primary), Incentive Designer (primary), Security Specialist (primary), Domain Expert (supporting), Data Analyst (supporting)

---

## Challenge 1: Trust Score Weight Discrepancy

**Raised by**: Orchestrator (observed)
**Agents involved**: Systems Architect, Incentive Designer

**Issue**: Systems Architect proposed Day One weights (Rule Clarity 40%, Community 30%, Transparency 20%, Longevity 10%) while Incentive Designer proposed different weights assuming payout data exists (Payout Reliability 40%, Rule Clarity 25%, Operational Stability 20%, Support 15%). These were designed for different contexts but presented as competing proposals.

**Resolution**: Per-firm phase transition model. Both sets of weights are correct for their respective data contexts. Weights shift per firm based on the number of Tier 2+ payout reports:
- Phase A (Day One, <20 reports): Systems Architect's weights
- Phase B (Transition, 20-49 reports): Linear blend
- Phase C (Day Two, 50+ reports): Incentive Designer's weights

**Accepted by**: Both agents. Systems Architect updated to v1.1, Incentive Designer updated to v2.0.

---

## Challenge 2: B2B Firewall — Verification-as-Proxy Breach

**Raised by**: Security Specialist
**Agents involved**: Systems Architect, Incentive Designer, Orchestrator

**Issue**: The paid "Verification Process" ($5-25K B2B service) creates an indirect path from payment to trust score improvement. If paid verification is the only path to "verified" status, and verified status influences scores (API-verified data gets 2.0x weight), then payment → verification → higher score. This breaches the B2B/trust score firewall.

**Resolution**: Orchestrator decision — ALL firms can self-verify through a free self-service portal (upload API credentials, provide documentation). The paid "Verification Process" provides white-glove support (dedicated onboarding, priority queue, integration engineering) but NO scoring benefit unavailable through the free path.

**Status**: Closed. No agents challenged the decision.

---

## Challenge 3: B2B Firewall — Schema vs. Physical DB Separation

**Raised by**: Security Specialist
**Agents involved**: Systems Architect, Orchestrator

**Issue**: Security Specialist recommended physically separate database instances for trust scoring and B2B billing. Systems Architect designed schema-based isolation within a single PostgreSQL instance (ADR-003).

**Resolution**: Orchestrator decision — Schema-based isolation accepted for launch (cost/simplicity appropriate for pre-revenue startup). Automated cross-schema access tests in CI pipeline. Documented migration path to physically separate database instances when B2B revenue exceeds $50K/month.

**Status**: Closed. Security Specialist flagged as residual risk in their register.

---

## Challenge 4: Seven Breach Vectors in B2B Firewall

**Raised by**: Security Specialist
**Agents involved**: Systems Architect

**Issue**: Security Specialist identified 7 ways the B2B/trust score firewall could fail: shared database, feature flag correlation, shared firm ID namespace, implicit signals from enhanced listings, organizational pressure, gradual erosion, and verification-as-proxy.

**Resolution**:
- Verification-as-proxy: Closed (see Challenge 2)
- Feature flag isolation: Trust Score Service has no access to feature flag system
- Organizational pressure: Written policy signed by founders + automated correlation monitoring
- Gradual erosion: Annual external audit + automated monthly correlation testing
- Others: Accepted as residual risks with mitigation measures documented

**Status**: Closed. All vectors have mitigation strategies.

---

## Challenge 5: Evidence Forensics — Screenshot Degradation

**Raised by**: Security Specialist, Domain Expert
**Agents involved**: Incentive Designer, Systems Architect

**Issue**: Security Specialist flagged that AI-generated screenshots will become indistinguishable from real screenshots within 12-18 months. Domain Expert independently confirmed that screenshot evidence will be primary for 2-3 years (not 12 months as architecture implied) due to limited API coverage.

**Resolution**: Accepted as a residual risk with three mitigations:
1. Three-tier confidence system (Tier 2 screenshots weighted 0.5x, Tier 4 API at 2.0x) properly weights evidence quality
2. Blockchain TX verification prioritized alongside cTrader API as high-quality alternatives
3. FPR monitoring (target <5% at launch, <2% by Month 12) with quarterly random audits

**Status**: Open — flagged for ongoing monitoring in Phase 4 growth metrics.

---

## Challenge 6: Trust Score Weight Validation (Domain Expert)

**Raised by**: Domain Expert
**Agents involved**: Incentive Designer

**Issue**: Domain Expert recommended shifting 5% from Community Rating to Payout Reliability (40% instead of 35%, Community Rating at 5% instead of 10%). Rationale: by Day Two (50+ reports), verified payout data IS the community signal — keeping Community Rating at 10% double-counts.

**Resolution**: Noted but not incorporated in this phase. The per-firm phase transition already handles this — Community Rating naturally decreases from 30% (Day One) to the Day Two weights. The exact Day Two split (35% vs 40% Payout Reliability) is a calibration decision that should be data-informed after launch.

**Status**: Flagged for post-launch calibration.

---

## Challenge 7: B2B Revenue Ceiling

**Raised by**: Domain Expert
**Agents involved**: Orchestrator

**Issue**: Domain Expert estimates realistic B2B Year 3 revenue at $295K-$1.17M, significantly below Phase 1 base case projection of $2.8M. Based on industry economics: top 20 firms can pay $25-50K, mid-tier ($5-15K), long tail ($1-3K). Total realistic customer count: 43-82 firms.

**Resolution**: Accepted as a serious concern. This reinforces the Phase 1 consensus that B2B revenue is the swing variable AND the highest-risk assumption. PropVerify must be viable on B2C revenue alone, with B2B as upside. This will be addressed in Phase 4 (Growth) revenue scenario planning.

**Status**: Forwarded to Phase 4.

---

## Challenge 8: Cold Start Data Distribution

**Raised by**: Domain Expert
**Agents involved**: Incentive Designer, Orchestrator

**Issue**: The cold start strategy targets 600 total reports but does not enforce distribution across firms. If 400/600 reports are about FTMO and Funded Next, PropVerify launches with "No Data" for most firms.

**Resolution**: Accepted. Set explicit per-firm targets: at least 20 reports for each of the top 20 firms by market share. Active recruitment of submitters for underrepresented firms, not just maximizing total volume. Domain Expert's revised cold start budget allocation ($18-30K with shift toward community outreach) accepted as reference.

**Status**: Incorporated — forwarded to Phase 4 for implementation planning.

---

## Challenge 9: Missing Data Collection Points

**Raised by**: Data Analyst
**Agents involved**: Systems Architect

**Issue**: Monitoring framework requires 8 new data points not in the technical architecture: referrer URL, device fingerprint, IP geolocation, navigation path, registration source, computation timing metadata, evidence perceptual hash, and firm external signals.

**Resolution**: Accepted. Data points to be incorporated into the technical architecture. Most significant additions: `monitoring_reader` cross-schema role (the ONLY permitted firewall exception) and `firm_external_signals` table (requires new web scraping pipeline).

**Status**: Forwarded to Systems Architect for architecture update (non-blocking for Phase 2 gate).

---

## Emergent Consensus

Three positions emerged across all five agents:

1. **The rule comparison engine (Day One) is the anchor product.** It requires no firm cooperation, no payout data, and no cold start period. While payout verification is the long-term moat, the rule engine provides immediate value and retains users while data accumulates.

2. **B2B revenue is the highest-risk assumption and likely lower than projected.** Domain Expert's $295K-$1.17M Year 3 estimate is materially below Phase 1's $2.8M base case. PropVerify must be viable on B2C subscriptions alone.

3. **Trust score credibility is bounded by data volume, not algorithm quality.** At 20 reports, the 95% confidence interval is ~33 percentage points. Most firms will have insufficient data for meaningful scores at launch. Display confidence honestly (provisional labels, confidence intervals) rather than overstating precision.
