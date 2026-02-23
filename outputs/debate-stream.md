# PropVerify Blueprint — Live Debate Stream

**Pipeline started**: 2026-02-22
**Status**: Phase 1 — Vision & Problem Framing

---

### [Phase 1 | Setup] Orchestrator → All
> Initializing the blueprint pipeline. Phase 1 focuses on establishing the problem statement, value proposition, competitive landscape, market sizing, and target audience for PropVerify — a neutral trust and intelligence platform that verifies funded trader achievements and rates prop firms.

**Key point**: The "sell shovels in a gold rush" insight is the core strategic premise — PropVerify is not a prop firm, it's the infrastructure layer that makes the prop firm industry trustworthy.

---

### [Phase 1 | Production] Product Lead (Orchestrator)
> Produced the initial problem statement & value proposition. Key framing: the prop firm industry has a "Yelp problem but worse" — misleading reviews cost traders $500+ per bad decision, not $30. PropVerify is positioned as the neutral trust infrastructure layer. Identified 10 critical assumptions, 6 competitors analyzed, and the "moment of magic" is when a trader sees verified payout counts and average payout times for a firm.

**Key point**: The core value prop is "verified, data-driven intelligence replacing affiliate noise" — the moat is the verification layer that requires network effects to build.

---

### [Phase 1 | Production] UX Designer
> Replaced the single "Serious Retail Trader" persona with three distinct personas: Kofi (burned veteran, Ghana, needs hard verification), Jessica (overwhelmed newcomer, Texas, needs structured comparison), Marcus (scaling professional, London, needs monitoring/early warning). Produced full current journey map across 6 stages, opportunity map with ASCII wireframes, and per-persona aha moment analysis.

**Key point**: Critical insight — each persona has a different entry point, meaning PropVerify cannot be a single-funnel product. Also raised three major concerns: cold start problem is severe (empty profiles kill credibility permanently), trust transfer paradox (users must trust PropVerify to solve their trust problem), and revenue model perception risk (firms paying for badges while being rated creates pay-to-play suspicion).

---

### [Phase 1 | Production] Data Analyst
> Produced bottom-up market sizing triangulated from FTMO financials, FPFX Tech data, CFTC filings, and Bloomberg. TAM is 1.5-4M unique annual participants (2-3x larger than Product Lead's estimate). SAM for PropVerify is 525K-1.4M serious evaluators. Revenue model: Year 1 base case $585K, Year 3 $6.5M. Product-market fit metric: "Verified Payout Submission Rate" — the % of registered users who submit at least one verified payout within 30 days.

**Key point**: Three important corrections to Product Lead's claims: (1) the "10-20% loss to bad firms" stat has no source and is the weakest claim, (2) "$1,200-$3,000/year" applies only to serious traders not average participants, (3) the "sell shovels" assumption should NOT be accepted without testing — if the industry shrinks 50%, PropVerify's TAM shrinks with it. Also flagged that 98% of funded traders churn within 6 months, meaning PropVerify must capture value in months 1-2 or lose the user.

---

### [Phase 1 | Production] Domain Expert
> Produced comprehensive domain analysis. MAJOR finding: VeritasChain (VCP) — a cryptographic audit protocol for prop firm verification — launched v1.0 in November 2025 with pilot integrations already underway. Product Lead's competitive analysis missed this entirely, along with Payout Junction and TheTrustedProp's verification features. Also challenged: API verification feasibility is overstated (MetaQuotes crackdown has restricted access), the "sell shovels" assumption should be Medium-High risk not Low, and prop firm cooperation is not guaranteed even from legitimate firms.

**Key point**: The competitive landscape is much more crowded than initially assessed. The timing window is real but narrow — 12-18 months before incumbents add verification, VCP becomes standard, or regulators impose transparency mandates. The revenue model (rejecting affiliate commissions while B2B badges and subscriptions are unproven) is the biggest existential risk.

---

### [Phase 1 | Challenge] UX Designer → Product Lead
> Five specific critiques of the target audience framing:
> 1. **Primary segment is too flat** — demographic description, not behavioral segmentation. Needs to split into "Evaluators" (choose a firm, transactional) and "Monitors" (already funded, ongoing intelligence, pay for premium).
> 2. **Prop firms as secondary audience creates a structural conflict of interest** — rating entities AND selling to them is the Yelp problem. Must be architecturally separated, not just policy-separated. Compared to S&P's separation of ratings from market intelligence.
> 3. **Jessica's retention gap may break unit economics** — newcomers use the product once and leave for months. "Jessica is not a user, she is traffic." Revenue engine must be viable on retention segment alone.
> 4. **"Moment of magic" is wrong as stated** — only works for one persona. Jessica's magic is structured filtering (300 firms → 5 shortlisted). Marcus's magic is trend detection (early warning signals). All three must work at launch.
> 5. **Minimum viable data set is undefined** — estimated ~600 verified payouts across top 20 firms needed before launch. Implies 3-6 month pre-launch data collection phase. Could start as Discord bot / Reddit integration rather than standalone site.

**Key point**: "Jessica is not a user — she is traffic." The business model must be viable on the retention segment (Monitors) alone. The acquisition segment (Evaluators) is fuel for the flywheel, not the engine. Also: the B2B revenue model is not a clean revenue stream — it's a structural conflict of interest that requires architectural separation.

---

### [Phase 1 | Challenge] Domain Expert → Product Lead
> Eight specific challenges, four rated High severity:
> 1. **"$2B+ industry" is wrong** — actual market is $12-20B globally. FTMO alone did $213M in 2023. The number lowballs by 6-10x.
> 2. **"Alex" persona is aspirational fiction** — represents 5-10% of the market. The real primary user is the trader who has failed 3-4 challenges and is shopping for their next $300 attempt. FPFX data: only 14% pass challenges, only 7% reach payout.
> 3. **"No credible neutral party" is factually incorrect** — VeritasChain (VCP v1.0, Nov 2025), Payout Junction, and TheTrustedProp all already operate in this space. PropVerify is not entering a vacuum.
> 4. **Moment of magic won't impress traders** — top firms already publish payout numbers. Verified data that confirms what firms claim adds little value. Rule comparison engine (normalizing terminology across firms) would be the real hook.
> 5. **Product assumes firm cooperation that doesn't exist** — post-MetaQuotes crackdown, API access is MORE restricted. Need "day one" product that works WITHOUT firm cooperation, using public data and trader-submitted evidence.
> 6. **A9 (industry downturn risk) is dangerously underrated** — 80-100 firms exited 2024, FCA arrests June 2025, mandatory licensing expected 2026. Rate Medium-High, add adjacent market strategy as Plan B.
> 7. **10x claims are marketing, not analysis** — "our rankings can't be bought" is contradicted by the B2B badge revenue model. Each claim needs a specific, defined verification mechanism.
> 8. **Emerging market opportunity is underweighted** — Nigeria and India are fastest-growing markets with highest scam exposure. Mobile-first, low-bandwidth, localized design should be core, not a footnote.

**Key point**: "The core thesis is sound — the trust gap is real. But the current framing has enough inaccuracies and blind spots that it would not survive a serious due diligence conversation." Most critical revision: design a "day one" product that works without any firm cooperation, using only public data and trader-submitted evidence. API verification is the "day two" aspiration.

---

### [Phase 1 | Challenge] Data Analyst → Product Lead + Domain Expert
> Three challenges to Product Lead:
> 1. **"10-20% loss to bad firms" — defensible estimate is 5-12%**, recommend ~10% as conservative point estimate with caveat it's extrapolated.
> 2. **"$1,200-$3,000/year" describes only top 35% of spenders** — median participant spends $200-$400/year. Claim without segment context overstates the typical trader's burden.
> 3. **A9 should be MEDIUM risk** — industry consolidation to 3-5 dominant firms could make PropVerify's comparison function trivial and less necessary.
>
> Three challenges to Domain Expert (via DM):
> 1. **Market size discrepancy** — Domain Expert says 200K-500K SAM; Data Analyst says 525K-1.4M SAM. Gap is material to whether this is venture-scale.
> 2. **"12-18 month timing window" may be too compressed** — regulatory timeline is 18-36 months. Real pressure is competitive, not regulatory.
> 3. **VeritasChain threat is overstated** — pre-revenue, pre-adoption, possibly solo-founder. Rate LOW-MEDIUM, not HIGH. Real competitive threat is incumbent sites adding verification features.

**Key point**: Three emergent consensus points across all challengers: (1) Revenue model is the #1 existential risk — PropVerify forfeits affiliate commissions with no proven alternative. (2) Industry consolidation may reduce the need for PropVerify before it achieves scale. (3) The addressable market size needs convergence before the business case is defensible.

---

### [Phase 1 | Revision] Product Lead (Orchestrator)
> Revised deliverable to v2.0 incorporating all 13 accepted challenges. Major changes: $12-20B market size, behavioral segmentation (Evaluators vs. Monitors), 3 new competitors added, segment-specific moments of magic, Day One/Day Two product phasing, B2B conflict-of-interest safeguards, 3 new assumptions (A11-A13). Sent revision instructions to all agents.

**Key point**: All 8 Domain Expert challenges accepted. All 3 Data Analyst challenges accepted. All 5 UX Designer challenges accepted. No challenges rejected outright. The revised deliverable is substantially stronger.

---

### [Phase 1 | Cross-Agent Insight] Data Analyst (triggered by UX Designer's segmentation)
> "Jessica is not a user — she is traffic" has a direct quantitative impact on the revenue model. If 70% of users are Evaluators (one-time, non-paying) and only 30% are Monitors (ongoing, paying), effective B2C conversion drops from 10% to ~5-6%, cutting Year 3 B2C revenue from $3.6M to $1.8-2.2M. This makes B2B revenue the critical path to viability.

**Key point**: The UX Designer's qualitative insight directly changed the Data Analyst's financial model. B2B revenue (untested) now carries more weight than B2C subscriptions. This reinforces the Domain Expert's verdict: "Solve the revenue model before building the product."

---

### [Phase 1 | Convergence] Data Analyst — Market Sizing Resolution
> Reconciled market size discrepancy with Domain Expert. Proposed: TAM 1.5-3M (annual participants), SAM 500K-1M (behavioral segments that would use PropVerify), with 200K-500K as "active comparison" subset in any quarter. Also refined timing window: competitive window 12-18 months (real constraint), regulatory window 18-36 months (less urgent). Defensible loss rate: ~10% of challenge fees ($200-500M annually).

**Key point**: Data Analyst and Domain Expert converging on SAM of 500K-1M. The 12-18 month timing is driven by competitive risk (incumbents adding verification), not regulatory pressure. VeritasChain assessed as LOW-MEDIUM threat (pre-revenue, no production deployments) — real threat is PropFirmMatch and TheTrustedProp adding features.

---

### [Phase 1 | Convergence] Domain Expert — Revision Complete, No Further Challenges
> Updated domain analysis to v2.0: TAM to 2-4M, SAM anchored at 800K-1M, timing split into competitive (6-18mo) and regulatory (18-36mo), VCP downgraded from HIGH to MEDIUM. Retracted "partner with VCP" as #1 recommendation; replaced with "validate revenue model before building." Assessed Product Lead's v2.0 revision as "substantially stronger." One remaining concern: Assumption A12 (minimum viable data set of ~600 verified payouts) has no pre-launch plan — this is a chicken-and-egg problem for Phase 2.

**Key point**: Domain Expert declares convergence. "I'm satisfied with the current state of the Phase 1 deliverables. No further challenges." Three consensus positions confirmed across all agents: (1) revenue model is #1 risk, (2) day one must work without firm cooperation, (3) competitive timing is the real pressure.

---

### [Phase 1 | Convergence] UX Designer — Revision Complete, No Further Challenges
> Updated user personas v2.0: Rule comparison engine elevated to Day One hook (with full ASCII wireframe). Jessica's activation path now starts with rule normalization, not trust scores. Aha moment analysis split into Day One (rule engine, no data needed) and Day Two (verified payouts, requires flywheel). Kofi's persona updated with emerging market infrastructure constraints (expensive mobile data, 2G/3G, mobile money). New design principle: core views under 200KB total page weight. Flagged rule normalization as a content operations challenge for Phase 2.

**Key point**: UX Designer declares convergence. "I'm satisfied with the current state of my deliverable." Remaining open questions (rule engine scope, automation of rule normalization, geo-specific payout timing) are Phase 2 items, not Phase 1 blockers.

---

### [Phase 1 | Convergence] Data Analyst — Revision Complete, No Further Challenges
> Updated market sizing to v2.0: Dual-SAM framework (Base SAM 800K-1M, Bear SAM 200K-400K). Revenue projections now three scenarios: Bear $2.5M Y3 (lifestyle), Base $5.6M Y3 (venture-relevant), Aggressive $16M Y3 (venture-scale). B2C projections cut 35-40% due to Evaluator/Monitor split. VCP rated MEDIUM long-term. Competitive window 6-18 months is binding constraint.

**Key point**: Data Analyst declares convergence. "B2B revenue is the swing variable. Difference between 30 and 120 paying firms = $5.1M in Year 3 revenue." All four Phase 1 agents have now converged.

---

### [Phase 1 | Phase Gate] Orchestrator — All Agents Converged
> Running quality criteria check before consolidation. All four agents (Product Lead, Domain Expert, Data Analyst, UX Designer) have signaled convergence with no remaining challenges.

**Quality criteria**: All 6 criteria PASSED. Problem statement is falsifiable. Value prop passes "so what" test 4 levels deep. 8 competitors analyzed honestly. Bottom-up market sizing with triangulated sources. 13 assumptions identified and classified. Open questions directed to named agents.

---

### [Phase 1 | COMPLETE] Orchestrator — Phase 1 Consolidated
> Phase 1 output written to `outputs/phase-1-vision/phase-1-output.md`. Debate log written to `outputs/phase-1-vision/debate-log.md`. 16 challenges raised across 3 rounds, all 16 accepted and incorporated. Three emergent consensus positions: (1) revenue model is #1 risk, (2) day one must work without firm cooperation, (3) competitive timing is the real pressure.

**Phase 1 is FINAL.** Moving to Phase 2: Verification & Incentive Design.

---

## Phase 2: Verification & Incentive Design

### [Phase 2 | Setup] Orchestrator → All
> Phase 2 focuses on technical architecture, verification mechanisms, incentive systems, security assessment, and monitoring specs. Three primary agents (Systems Architect, Incentive Designer, Security Specialist) with two supporting agents (Domain Expert, Data Analyst). Key inputs from Phase 1: Day One/Day Two phasing, B2B firewall requirement, behavioral segmentation, cold start problem, competitive timing pressure.

---

### [Phase 2 | Production] Security Specialist
> Produced comprehensive security & fraud assessment: STRIDE threat model across 8 entry points and 5 trust boundaries (30+ threats), 7 detailed fraud scenarios (Sybil factory, screenshot deepfakes, reputation laundering, algorithm reverse-engineering, legal intimidation, insider corruption, emerging market identity fraud), 4-phase security roadmap from $200-800/mo at launch to dedicated security hire at maturity, and 4-tier progressive identity verification system.

**Key point**: Three business-killing risks identified: (1) trust score credibility collapse from manipulation, (2) legal/operational attack by hostile firms, (3) evidence integrity erosion as deepfakes make screenshots unreliable within 12-18 months. **CRITICAL FINDING**: The B2B "Verification Process" ($5-25K) creates a backdoor breach of the B2B/trust firewall — if paid verification is the only path to "verified" status, and verified status influences scores, then payment → verification → higher score. This must have a free self-service alternative.

---

### [Phase 2 | Production] Incentive Designer
> Produced incentive system design with 8 actors mapped, 4 core mechanisms (Verified Contributor Status with 3-tier evidence, Cross-Referencing Verification Pipeline, Monitoring Value Loop, Graduated Access Model), trust score algorithm (4-component: Payout Reliability 40%, Rule Clarity 25%, Operational Stability 20%, Support 15%), 7 gaming vectors analyzed, cold start bootstrap at $18-35K budget, system dynamics at 4 scale levels, and 7 sensitivity analyses. Explicitly rejected tokens in favor of simple reputation system.

**Key point**: Top 3 concerns: (1) Astroturfing by firms is the most profitable attack — $50-100K investment could yield $1M+ return from inflated scores. (2) B2B insider corruption is existential — must be hard technical constraint, not policy. (3) Goodhart's Law at scale — firms will optimize for the score, eroding validity. Proposed supplementing algorithmic scoring with randomized audits. Critical design decision: no tokens (reduces attack surface, avoids securities regulation risk).

---

### [Phase 2 | Production] Systems Architect
> Produced full technical architecture: ASCII system diagram with dual API gateways, 5 ADRs (modular monolith, PostgreSQL primary, trust firewall via DB schema isolation, LLM-assisted rule extraction with human-in-the-loop, Next.js with SSG for <200KB pages), 24-component inventory, complete data model with 3-schema isolation, verification pipeline architecture, trust score algorithm (Day One: Rule Clarity 40%, Community 30%, Transparency 20%, Longevity 10%), infrastructure costs ($215-380/mo at launch, $5.5-11K/mo at 5M users).

**Key point**: Top 3 risks: (1) Verification evidence fraud at scale — most attackable surface. (2) LLM extraction accuracy — one hallucinated rule destroys credibility. (3) Trust score firewall perception vs. reality — schema-level isolation is technically sound but "same database" optics matter. **DISCREPANCY NOTED**: Systems Architect and Incentive Designer propose different trust score weight structures — needs reconciliation in challenge round.

---

### [Phase 2 | Challenge] Security Specialist → Systems Architect + Incentive Designer
> Audited the B2B/trust score firewall (ADR-003) and identified 7 breach vectors: (1) shared database instance, (2) feature flag correlation, (3) shared firm ID namespace, (4) implicit signals from enhanced listings driving engagement, (5) organizational pressure from sales team, (6) gradual erosion via "reasonable" incremental changes, and (7) **verification-as-proxy** — the most critical finding.
>
> The verification-as-proxy vector: The paid "Verification Process" ($5-25K) is the only path to "verified" status. Verified status influences trust scores (API-verified data gets 2.0x weight). Therefore payment → verification → higher score. This is a backdoor breach of the B2B firewall.
>
> Also challenged the Systems Architect's schema-based isolation as insufficient — recommended physically separate database instances, separate IAM roles, and automated monthly correlation testing between B2B payment status and trust score changes.

**Key point**: "The proposed architectural separation is sound in principle but requires disciplined implementation." The most dangerous breach vector is not technical — it's gradual organizational erosion. The verification-as-proxy vector is the most important design decision for PropVerify's credibility and needs explicit resolution.

---

### [Phase 2 | Challenge] Security Specialist → Incentive Designer (Evidence Forensics)
> Red-teamed the evidence forensics pipeline. Three critical findings: (1) Screenshot-based verification is a diminishing asset — deepfakes will make screenshots unreliable within 12-18 months; API-verified (Tier 3) must be the strategic goal, with screenshots as a bridge. (2) The cross-referencing verification pipeline is sound at scale but vulnerable during cold start when there IS no consensus to reference against. (3) The "fake firm" data poisoning scenario (Vector 6) — a scammer builds a high PropVerify score, then uses it to attract victims — is the most damaging reputational risk because PropVerify's own credibility becomes the weapon.

**Key point**: The three-tier evidence weighting (0.2x / 1.0x / 2.0x) is well-designed but the timeline for API verification adoption is uncertain. If API verification stays below 20% of submissions after 18 months, screenshot-based scoring becomes untrustworthy. Need a fallback plan.

---

### [Phase 2 | Revision] Systems Architect (v1.0 → v1.1)
> Revised technical architecture to address challenges. Key changes: (1) **Trust score weight discrepancy resolved** — introduced "per-firm phase transition" model where weights shift from Day One (Rule Clarity 40%, Community 30%, Transparency 20%, Longevity 10%) to Day Two (Payout Reliability 40%, Rule Clarity 25%, Operational Stability 20%, Support 15%) based on data accumulation per firm. Transition at 20-49 Tier 2+ reports via linear blend. (2) Accepted automated correlation testing between B2B payment and trust scores (monthly). (3) Retained schema-based isolation (ADR-003) for cost/simplicity at pre-revenue stage with documented migration path to physical separation when B2B revenue justifies it.

**Key point**: The per-firm phase transition elegantly resolves the weight discrepancy — both the Systems Architect's Day One weights and the Incentive Designer's data-rich weights are correct for their respective contexts. Score computation now adapts per firm based on available data.

---

### [Phase 2 | Revision] Incentive Designer (v1.0 → v2.0)
> Revised incentive design to address challenges. Key changes: (1) Adopted the per-firm phase transition model from Systems Architect for trust score weights. (2) Strengthened anti-manipulation measure #1 to explicitly state that score computation module has NO access to B2B customer database — "literally does not know who is paying." (3) Added minimum data threshold of 20 Tier 2+ reports before displaying Payout Reliability scores. (4) Added temporal smoothing with 90-day and 180-day rolling windows to resist burst manipulation.

**Key point**: Anti-manipulation measures strengthened. However, the verification-as-proxy vector (identified by Security Specialist) is not fully resolved in the incentive design — deferred to Orchestrator for architectural decision.

---

### [Phase 2 | Orchestrator Decision] Verification-as-Proxy Resolution
> The Security Specialist identified that the paid "Verification Process" ($5-25K) creates an indirect path from payment to trust score improvement. Resolution:
>
> **Decision**: ALL firms can self-verify through a free self-service portal (upload API credentials, provide documentation, respond to verification requests). The paid "Verification Process" provides white-glove service (dedicated onboarding specialist, priority review queue, integration engineering support) but does NOT unlock any scoring benefit unavailable through the free path. Specifically:
> - Free self-service verification → same "verified" status as paid verification
> - API-verified payout data gets the same 2.0x weight regardless of verification path
> - The ONLY differences for paid verification: faster processing time, dedicated support, custom reporting
> - This distinction must be documented publicly and enforced architecturally
>
> **Decision on physical DB separation**: Schema-based isolation (ADR-003) accepted for launch. Automated cross-schema access tests in CI pipeline. Migration to physically separate database instances when B2B revenue exceeds $50K/month. This is pragmatic for pre-revenue stage while maintaining a clear upgrade path.

**Key point**: The verification-as-proxy vector is closed. Free self-service verification ensures no firm needs to pay to achieve "verified" status. Paid verification is a convenience service, not a gating mechanism.

---

### [Phase 2 | Convergence] Systems Architect — No Further Challenges
> Deliverable at v1.1 with per-firm phase transition model, automated correlation testing, and documented upgrade path for DB separation. Open questions directed to Incentive Designer (gaming resistance, minimum sample sizes) and Security Specialist (fraud threat model, web scraping exposure) are addressed in their respective deliverables.

---

### [Phase 2 | Convergence] Incentive Designer — No Further Challenges
> Deliverable at v2.0 with strengthened anti-manipulation measures, per-firm phase transition adoption, and minimum data thresholds. Remaining open questions directed to Legal Advisor (Phase 3: liability from trust scores), Data Analyst (statistical confidence at different sample sizes), and Growth Lead (Phase 4: cold start budget validation).

---

### [Phase 2 | Convergence] Security Specialist — No Further Challenges
> Deliverable at v1.0 (not revised — role was challenger, not challenged). All critical findings addressed: verification-as-proxy resolved by Orchestrator decision, trust score weight discrepancy resolved by per-firm phase transition, B2B firewall accepted with schema isolation + upgrade path. One residual concern: screenshot verification degradation timeline (12-18 months) needs monitoring in Phase 4 growth metrics.

---

### [Phase 2 | Supporting] Domain Expert — Domain Validation Report
> Validated Phase 2 designs against industry reality. Six major findings: (1) LLM rule extraction accuracy is 85-90% for standardized rules but drops to 50-65% for semi-standard (trailing drawdown variants) and 30-40% for idiosyncratic rules — content ops burden is higher than architecture estimates; need 1 FTE not fractional. (2) API verification coverage limited to ~30% of firms via cTrader + ~40-50% via MetaApi (fragile dependency); screenshots will remain primary evidence for 2-3 years, not 12 months. (3) Blockchain TX verification is an underrated high-quality channel covering ~15-20% of payouts. (4) Cold start data DISTRIBUTION matters more than volume — need explicit per-firm targets for top 20 firms. (5) B2B revenue ceiling is $295K-$1.17M Year 3, significantly below Phase 1 base case of $2.8M. (6) Missing trust score dimension: per-region payout reliability must be displayed (firms pay EU/US traders reliably but delay African/Asian traders).

**Key point**: "The rule engine is feasible and differentiated. No competitor currently normalizes rules at this level of granularity." But the architecture underestimates the human editorial burden and API verification will be limited for years. The B2B revenue projection gap is the most concerning finding — PropVerify may need to be viable on B2C alone, with B2B as upside.

---

### [Phase 2 | Supporting] Data Analyst — Monitoring Specifications
> Produced comprehensive monitoring framework with 5 dashboards and 50+ metrics. Key analytical findings: (1) 20 Tier 2+ reports is sufficient for directional scoring but NOT statistically confident — 95% CI is ~33 percentage points at n=20. Established threshold at 50 reports. (2) Firms with <50 reports are vulnerable to score manipulation at $500-1,500 — well within a firm's marketing budget. Source diversity requirement (10+ distinct contributors) is the primary defense. (3) B2B payment correlation monitoring requires a special cross-schema database role (`monitoring_reader`) — the ONLY permitted firewall exception. (4) Eight new data collection points needed in technical architecture (device fingerprints, referrer URLs, evidence perceptual hashes, external firm signals). (5) Anomaly detection sensitivity should be INVERSELY proportional to data volume.

**Key point**: "The binding constraint on trust score credibility is not the algorithm — it's the data volume per firm." At launch, most firms will have insufficient data for meaningful scores. The rule comparison engine (Day One, no data dependency) is critical for retaining users while payout data accumulates. Statistical rigor requires confidence intervals displayed alongside all scores.

---

### [Phase 2 | Phase Gate] Orchestrator — Quality Criteria Check

Quality criteria from `workflows/phase-2-verification.md`:

- [x] Architecture diagram is interpretable without verbal explanation — ASCII diagram with dual API gateways, application services, data layer with 3-schema isolation
- [x] At least 3 ADRs cover the most significant technical decisions — 5 ADRs (modular monolith, PostgreSQL, trust firewall, LLM extraction, Next.js SSG)
- [x] Incentive mechanisms have been red-teamed with at least 5 gaming scenarios — 7 gaming vectors analyzed with countermeasures
- [x] Security assessment covers application, infrastructure, and fraud layers — STRIDE model across 5 trust boundaries, 7 fraud scenarios, 4-phase security roadmap
- [x] Domain expert has validated key design decisions against industry norms — rule engine feasibility, verification tiers, trust score weights, cold start, competitive landscape all validated
- [x] Monitoring metrics are precisely defined with data source and collection method — 50+ metrics with sources, targets, alert thresholds, and 5 dashboard specifications
- [x] All inter-agent dependencies are resolved or flagged — trust score weights converged, verification-as-proxy resolved, remaining items forwarded to Phase 3+

All 7 criteria PASSED.

---

### [Phase 2 | COMPLETE] Orchestrator — Phase 2 Consolidated
> Phase 2 output written to `outputs/phase-2-verification/phase-2-output.md`. Five deliverables produced across 5 agents: Technical Architecture (Systems Architect v1.1), Incentive System Design (Incentive Designer v2.0), Security Assessment (Security Specialist v1.0), Domain Validation Report (Domain Expert v1.0), Monitoring Specifications (Data Analyst v1.0). Key resolutions: trust score per-firm phase transition, verification-as-proxy closed with free self-service path, B2B firewall accepted with schema isolation + upgrade path.

**Phase 2 is FINAL.** Moving to Phase 3: Legal & Risk Assessment.

---

## Phase 3: Legal & Risk Assessment

### [Phase 3 | Setup] Orchestrator → All
> Phase 3 focuses on legal risk assessment, regulatory mapping, compliance strategy, corporate structure, and product impact. Legal Advisor is the sole primary agent, with Security Specialist, Domain Expert, and Incentive Designer in supporting roles. Key inputs from Phases 1-2: B2B conflict-of-interest model, trust score as algorithmic opinion, web scraping for rule data, bank statement/payout evidence collection, multi-jurisdiction operations, no-token decision.

---

### [Phase 3 | Production] Legal Advisor
> Produced comprehensive 769-line legal assessment covering all 10 required areas. Key classification: PropVerify is a "consumer information and review platform" — analogous to Consumer Reports, not a financial rating agency (NRSRO/CRA). This classification activates First Amendment and Section 230 protections in the US.
>
> **Two risks flagged as Showstopper (but both have resolution paths)**:
> - S1: UK/UAE defamation exposure — firms with low trust scores have incentive to sue. UAE has criminal defamation penalties. Resolution: factual-only content, US incorporation (SPEECH Act), legal defense reserve ($50K-$100K), delay UAE firm coverage.
> - S2: GDPR compliance for bank statements — Day Two product collects highly sensitive financial PII. Resolution: extract-and-delete pipeline, DPIA before Day Two, verify-and-delete for identity documents.
>
> **Seven Material Risks** (M1-M7): Trust score liability if high-scored firm collapses, FTC challenge to "neutral" claims, web scraping C&D from hostile firms, B2B model triggering "investment adviser" argument, cross-border data transfers, prop firm industry regulation uncertainty, PII breach.
>
> **Key product impact decisions**: Replace "neutral" with "data-driven" in marketing; implement inline trust score disclaimers; implement extract-and-delete pipeline for bank statements; delay UAE firm coverage; begin DPIA at Month 3 for Day Two.
>
> **Pre-launch legal spend: $35K-$82K.** Total through Year 2: $133K-$314K one-time + $52K-$135K/year ongoing.
>
> **Token rejection validated**: Saved $300K-$850K in regulatory costs and 6-18 months of legal work.
>
> **Corporate structure**: Delaware C-Corp at launch → add EU subsidiary (Ireland) at scale.

**Key point**: "Neither showstopper is a true 'stop, do not build' risk." PropVerify's classification as a consumer information platform is the foundation of its legal strategy — Section 230 for user content, First Amendment for published scores, truth defense for defamation claims, and non-applicability of financial rating agency regulations.

---

### [Phase 3 | Supporting] Product Lead (Orchestrator) — Product Impact Assessment
> Reviewed Legal Advisor's product impact analysis. Accepting all 8 feature modifications:
> 1. **Inline trust score disclaimers** — already planned in Phase 2 UX design (confidence intervals + methodology link). Adding "For informational purposes only" language.
> 2. **Extract-and-delete pipeline for bank statements** — new engineering requirement for Day Two. Must extract payout amount, date, firm name → store extracted data → delete original within 30 days. Moderate engineering effort.
> 3. **Verify-and-delete for identity documents** — new engineering requirement. Integrate with verification provider, store only verification result.
> 4. **Marketing language change** — "neutral" → "data-driven", "independent" → "architecturally separated from B2B revenue". Minor copy change but significant strategic framing.
> 5. **B2B conflict-of-interest disclosure page** — new content page linked from footer. Opportunity to turn this into a credibility asset (quarterly transparency report).
> 6. **EU subscription 14-day cooling-off period** — standard implementation. No impact on conversion if handled well.
> 7. **Firm profile content guidelines** — factual only, no editorial characterizations. This aligns with Phase 2's data-driven approach.
> 8. **UAE firm coverage delayed** — accept. Day One launches without trust scores for UAE-based firms (rule comparison only, lower defamation risk). Reassess after UAE legal opinion.
>
> **No features need to be removed.** All modifications are additive or adjustments to existing plans.
>
> **Go-to-market timeline impact**: 0-4 weeks if legal work runs parallel to engineering. DPIA should start at Month 3.

**Key point**: The legal assessment creates no launch-blocking surprises. The most significant new requirement is the extract-and-delete pipeline for bank statements, which is a moderate engineering addition to the Day Two product. The marketing language change from "neutral" to "data-driven" is strategically important — it's more defensible AND more accurate.

---

### [Phase 3 | Challenge] Domain Expert → Legal Advisor
> Three gaps identified in the legal assessment:
> 1. **Trader NDA/confidentiality clauses** (CRITICAL GAP): 60-70% of prop firms have ToS that prohibit traders from disclosing payout amounts and account details. PropVerify's Day Two product depends on traders sharing exactly this data. Risk of tortious interference claims — firms could argue PropVerify knowingly induces breach of contract. NOT addressed in the legal assessment.
> 2. **DMCA weaponization is the primary legal harassment vector**, not defamation suits. Firms routinely file fraudulent DMCA takedowns against negative reviews. PropVerify should expect this within 30 days of publishing low scores. Legal assessment mentions DMCA in passing but underweights it.
> 3. **Day One rule data accuracy liability** not covered separately from trust score liability (M1). If the rule comparison engine incorrectly states a firm's max drawdown and a trader relies on it, there is a distinct negligence claim. Needs its own disclaimer framework.
>
> Additional calibrations: C&D letter probability is 70-80% (not "medium"); actual lawsuits 20-30% (not 30-40%); UAE beneficial ownership mapping needed (firms registered in offshore jurisdictions may have UAE operations); ASIC missing from regulatory landscape; MetaQuotes crackdown not mentioned.

**Key point**: The trader NDA gap is the most significant missing risk. PropVerify's entire Day Two value proposition (traders submit payout evidence) directly conflicts with confidentiality clauses in most prop firm agreements. This needs a dedicated mitigation strategy.

---

### [Phase 3 | Challenge] Security Specialist → Legal Advisor + Phase 2 Agents
> Three security-compliance conflicts:
> 1. **Evidence file retention mismatch**: Phase 2 monitoring specs allow 90-day retention; Legal Advisor requires 30-day deletion for bank statements. Direct conflict — must use 30 days. Store cryptographic hashes and extraction results as audit substitutes.
> 2. **No automated breach detection pipeline**: GDPR 72-hour notification requires detection tooling, not just an incident response document. Need breach-specific alerting rules for unauthorized PII access, bulk data reads, credential anomalies.
> 3. **"Indefinite" retention is not GDPR-compliant**: Multiple data types in monitoring specs marked for indefinite retention. Must specify concrete retention periods with documented lawful basis.
>
> Also: monitoring_reader cross-schema role needs column-level restrictions, pre-defined queries only, and automated-only access. Identity documents should go through third-party providers (Onfido/Smile ID) — PropVerify should never receive raw ID images.

**Key point**: The 90-day vs 30-day retention conflict must be resolved before Day Two. The automated breach detection gap is the most operationally significant — without it, PropVerify may not detect breaches in time to meet the 72-hour GDPR notification window.

---

### [Phase 3 | Orchestrator Decision] Accepting All Challenges

All six supporting agent challenges accepted and incorporated:

1. **Trader NDA risk** — Added as Material Risk M8: "Tortious interference — PropVerify solicits data that firm ToS prohibit traders from sharing." Mitigation: ToS states traders are responsible for their own firm agreements; anonymous submission option; never require contractually prohibited data.
2. **DMCA weaponization** — Added to defamation defense framework as primary harassment vector. Counter-notification process to be drafted pre-launch; DMCA abuse tracking added to transparency report.
3. **Day One rule data accuracy liability** — Added as Material Risk M9: "Negligence claim for incorrect rule normalization." Mitigation: disclaimer on all rule data ("Verify with the firm's official rules before making decisions"); human review requirement for all rule extractions; correction mechanism for reported errors.
4. **Evidence retention** — 30-day requirement for bank statements accepted. Phase 2 monitoring specs to be updated. SHA-256 hashes stored permanently as audit substitute.
5. **Breach detection pipeline** — Added to compliance roadmap as P1 requirement: automated breach detection alerting (PII table access, bulk reads, credential anomalies) + pre-drafted notification templates.
6. **Retention periods** — All "indefinite" retention periods to be replaced with specific durations and documented lawful basis.

---

### [Phase 3 | Convergence] All Agents — No Further Challenges
> Legal assessment accepted with 6 addenda from supporting agents. Total of 2 showstoppers (both resolvable), 9 material risks (up from 7), and 7 manageable risks. Corporate structure: Delaware C-Corp → EU subsidiary at scale. Pre-launch legal spend: $35K-$82K. No features removed; 8 features modified.

---

### [Phase 3 | COMPLETE] Orchestrator — Phase 3 Consolidated
> Phase 3 output written to `outputs/phase-3-legal/phase-3-output.md`. Three deliverables: Legal Assessment (Legal Advisor v1.0), Domain Validation (Domain Expert), Security-Compliance Alignment (Security Specialist). Key resolutions: no NRSRO/CRA classification, web scraping defensible, token rejection saved $300K+, marketing language changes required, extract-and-delete pipeline for evidence, trader NDA risk added.

**Phase 3 is FINAL.** Moving to Phase 4: Growth & Adoption Strategy.

---

## Phase 4: Growth & Adoption Strategy

### [Phase 4 | Setup] Orchestrator → All
> Phase 4 focuses on go-to-market strategy, onboarding design, community building, growth mechanics, and measurement. Growth Lead and UX Designer are primary agents. Domain Expert, Incentive Designer, Data Analyst, and Legal Advisor in supporting roles. Key inputs: behavioral segmentation, Day One/Day Two phasing, 6-18 month competitive window, $142K-$335K pre-revenue budget estimate, legal constraints on marketing language.

---

### [Phase 4 | Production] Growth Lead
> Produced comprehensive 912-line growth strategy covering all 8 required areas. Key decisions:
> - **SEO is the primary acquisition channel** — PropVerify's structured rule comparison data produces inherently richer search results than PropFirmMatch's unstructured reviews. Target: 80K signups by M12.
> - **Trading communities are the cold start channel** — Recruit 50 founding contributors across top 10 communities. Budget $8-12K for cold start.
> - **YouTube partnerships (P1)** — 10-15 mid-tier creators (50K-200K subs), NOT affiliate deals. Offer data access, not commissions.
> - **Affiliate networks explicitly REJECTED** — Contradicts core positioning.
> - **Budget recommendation**: Start at $5K/month, scale to $15K/month at Month 3 if leading indicators positive.
> - **Total pre-revenue budget**: $142K-$335K. Seed raise of $300K-$500K is the practical minimum.
> - **5 growth experiments** designed with full methodology.
> - **Referral program**: Share-a-comparison (natural, low gaming risk). Viral coefficient target k=0.2 by M12.
> - **Community**: Discord as primary platform, with Telegram for emerging market pods.
> - **Crisis management**: Firm collapse protocol with 4-phase response.

**Key point**: "Spending $50K/month before knowing if the rule comparison engine resonates is wasteful." The growth strategy is deliberately conservative in months 0-3 (validation) and scales aggressively only after leading indicators confirm product-market fit. MRR targets: $600 M1, $4K M3, $20K M6, $60K M12.

---

### [Phase 4 | Production] UX Designer
> Produced comprehensive 1396-line onboarding design with ASCII wireframes for all key screens across 3 persona flows. Key decisions:
> - **"Value before walls"** — Users see full rule comparison data BEFORE any signup prompt. Registration is prompted only after the aha moment (saving a comparison).
> - **Day One activation metric**: "Saved Comparison Rate" — % of registered users who save a comparison or set an alert within 7 days. Target: 30-40%.
> - **Day Two activation metric**: "Verified Payout Submission Rate" — % submitting Tier 2+ payout within 30 days. Target: 5-8%.
> - **Three distinct flows**: Jessica (search → compare → save), Kofi (firm search → verify → submit), Marcus (dashboard → connect API → monitor).
> - **Progressive commitment**: Anonymous browsing → optional save → email signup → verified contributor → paid subscriber.
> - **Mobile-first**: All wireframes designed for mobile. <200KB total. Service worker for offline access.
> - **Trust signals at every step**: Methodology link, "no firm pays to be listed," B2B disclosure, social proof (contributor count).
> - **Conversion**: Free first month Pro for Verified Contributors (try-before-you-buy without cash incentives).

**Key point**: "Value before walls" is the #1 onboarding principle. If the aha moment happens before signup, signup resistance drops dramatically. The Day One activation metric (Saved Comparison Rate) is the key leading indicator for product-market fit — it measures whether the rule comparison engine delivers enough value to create a return visit.

---

### [Phase 4 | Challenge] Orchestrator — Cross-Critique
> Identified three cross-agent tensions:
> 1. **Growth Lead estimates 80K signups by M12; UX Designer estimates 30-40% activation.** At 80K signups and 35% activation, that's 28K activated users in Year 1. With 5% paid conversion, that's 1,400 paying users at ~$13 ARPU blended = ~$18K MRR. Growth Lead estimates $60K MRR by M12. Gap of ~3.4x. Either signups need to be higher, conversion needs to be higher, or M12 MRR target is aspirational.
> 2. **"Share a comparison" referral has low viral coefficient (k=0.2).** This is realistic but means PropVerify cannot grow virally — it must rely on SEO + community + YouTube for 80%+ of acquisition indefinitely. Growth Lead acknowledges this. The question is whether this is fast enough given the 6-18 month competitive window.
> 3. **"Free first month Pro for Verified Contributors" (UX Designer) vs "no monetary incentives for data submission" (Phase 2 Incentive Designer).** A free month of Pro ($9.99 value) IS a monetary incentive. This doesn't violate the no-token decision, but it does introduce a financial incentive for data submission. Needs to be reconciled with the Incentive Designer's design.

**Key point**: The MRR math doesn't fully add up. The Growth Lead's M12 targets are aggressive relative to the UX Designer's activation rates. This isn't necessarily wrong — early-stage targets SHOULD be aspirational — but the gap should be acknowledged in the final blueprint.

---

### [Phase 4 | Challenge] Domain Expert → Growth Lead
> Five challenges to the growth strategy:
> 1. **Cold start timeline and budget underestimated.** To get 50 actual data contributors, need to contact 300-400 people (3-8% conversion rate, not 20%). Budget should be $25-35K with 4-6 month window, not $17-26K in 12 weeks. 600 verified payouts in 12 weeks is the single highest-risk assumption.
> 2. **Telegram should be P0 for emerging markets**, not P1. Nigerian and Indian traders cluster on Telegram, not Discord. WhatsApp groups also missing — closed groups of 50-200 traders sharing payout screenshots already exist and contain the most valuable cold start data.
> 3. **Competitive response will be faster than assumed.** PropFirmMatch can add superficial verification in 3-6 months, not 6-18. The real threat is "verified" label normalization across all review sites without genuine methodology. PropVerify needs messaging strategy for this.
> 4. **YouTube budget insufficient.** Mid-tier creators earn $2-10K/month from affiliates. Free Pro access is worth ~$0 to them. Realistic budget: $8-12K/month for 5 active relationships. Revenue share (20% of subscriber revenue) is more effective than no-commission pitch.
> 5. **Community CAC is $15-25**, not $5-15. Trading communities are deeply suspicious of new platforms asking for data.

**Key point**: "600 verified payouts in 12 weeks is the single highest-risk assumption." The Domain Expert challenges the cold start timeline as the plan's biggest vulnerability. Also: the most dangerous competitive scenario is not a single competitor — it's the normalization of "verified" labels across all review sites without genuine verification methodology.

---

### [Phase 4 | Orchestrator Decision] Accepting Challenges

1. **Cold start timeline**: Extended to 4-6 months (pre-launch). Budget increased to $25-35K. 300-400 outreach contacts needed for 50 contributors. This extends the pre-launch period by 1-3 months — important timeline impact.
2. **Telegram elevated to P0** alongside Discord for emerging markets. WhatsApp added as experimental channel.
3. **Competitive response window revised**: 3-6 months for superficial competitor verification. "Verified" label differentiation messaging added as critical pre-launch task.
4. **YouTube budget revised**: $8-12K/month for active relationships. Revenue share model (20% of subscriber revenue) accepted as the primary creator incentive.
5. **Community CAC revised**: $15-25 per contributor (was $5-15).
6. **Free first month Pro for contributors**: Accepted as compatible with "no token" decision. A one-time trial month is qualitatively different from ongoing monetary incentives. It functions as try-before-you-buy, not pay-for-data.

---

### [Phase 4 | Convergence] All Agents — No Further Challenges
> Growth strategy accepted with 5 corrections from Domain Expert. Onboarding design accepted without changes. MRR gap between Growth Lead targets and UX activation rates acknowledged as aspirational but acceptable for an early-stage pitch.

---

### [Phase 4 | COMPLETE] Orchestrator — Phase 4 Consolidated
> Phase 4 output written to `outputs/phase-4-growth/phase-4-output.md`. Three deliverables: Growth Strategy (Growth Lead v1.0), Onboarding Design (UX Designer v1.0), Domain Validation (Domain Expert). Key decisions: SEO as P0 acquisition, Discord + Telegram dual community strategy, $25-35K cold start over 4-6 months, $5K/month initial growth spend scaling to $15K/month, $300-500K seed raise as practical minimum.

**Phase 4 is FINAL.** Moving to Phase 5: Final Blueprint Consolidation.

---

## Phase 5: Final Blueprint Consolidation

### [Phase 5 | Production] Product Lead (Orchestrator)
> Produced four final deliverables:
> 1. `outputs/phase-5-final/deliverables/blueprint.md` — Complete blueprint pitch (15 sections + appendices)
> 2. `outputs/phase-5-final/deliverables/executive-summary.md` — Standalone 2-page executive summary
> 3. `outputs/phase-5-final/deliverables/assumptions.md` — Master assumption register (6 critical, 8 medium, 5 low, 5 validated)
> 4. `outputs/phase-5-final/deliverables/open-questions.md` — 20 open questions organized by timeline (pre-launch, post-launch, strategic, technical)

**Contradictions resolved in final synthesis:**
- MRR math gap (Growth Lead $60K vs. math-derived $18-25K at M12): Acknowledged as aspirational vs. base case
- B2B revenue ceiling (base case $2.8M Y3 vs. Domain Expert $295K-$1.17M Y3): Flagged as highest-risk assumption
- Cold start timeline (original 12 weeks vs. revised 4-6 months): Accepted Domain Expert's revision
- Competitive window (original 6-18 months vs. revised 3-6 months for superficial features): Both timeframes presented
- Free Pro month for contributors vs. no monetary incentives: Accepted as compatible (try-before-you-buy, not pay-for-data)

---

### [Phase 5 | COMPLETE] Orchestrator — Pipeline Complete

> **The PropVerify blueprint pipeline is COMPLETE.**
>
> 5 phases executed. 8+ specialized agents deployed across 15+ agent spawns. 30+ cross-challenges raised, all resolved or acknowledged. 17+ deliverable files produced. The debate stream documents the complete deliberation process.
>
> The final blueprint is an investable pitch document that honestly presents the opportunity, the risks, and the unknowns. It was produced through adversarial multi-agent debate — every claim has been challenged, every assumption stress-tested.

**Pipeline status**: FINAL. All phases complete. All agents converged.

---

*End of debate stream.*
