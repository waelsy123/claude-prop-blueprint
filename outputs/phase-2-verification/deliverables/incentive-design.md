# Incentive System Design — PropVerify

**Version**: 2.0 (Post-Challenge Revision)
**Author**: Incentive Designer
**Phase**: 2 (Verification & Incentive Design)
**Date**: 2026-02-23

---

## 1. Actor Map

Every mechanism in this document starts from the same question: what does each actor actually want, and how can we make the system's goals their optimal strategy?

| Actor | True Objectives | Actions Available | Information Set | Alignment with PropVerify |
|---|---|---|---|---|
| **Trader — Evaluator (Jessica)** | Find a reliable firm, spend as little money and time as possible, avoid getting scammed | Search, filter, compare firms; register; bookmark; leave | Public firm marketing, affiliate blogs, scattered community opinions | **High alignment on read, zero alignment on write.** Jessica consumes data but has nothing to contribute. She is traffic, not a data source. |
| **Trader — Burned Veteran (Kofi)** | Never get burned again; warn others; find a firm that pays traders in his region | Search, compare, submit payout evidence (positive or negative), write reviews, share on social media | Personal payout/denial history, community anecdotes, geo-specific experience | **Very high alignment.** Kofi is motivated by both self-interest (find a better firm) and altruism (warn others). He is the ideal early contributor — if the submission process respects his time and bandwidth constraints. |
| **Trader — Scaling Professional (Marcus)** | Monitor firm health, detect early warnings, optimize funded account portfolio, verify his own track record | Search, compare, submit payout evidence, connect API, set alerts, subscribe to premium | Personal multi-firm payout data, real-time payout timing, rule change observations | **Very high alignment.** Marcus benefits directly from contributing data (his own monitoring improves with better aggregate data). He is the revenue engine and the highest-quality data source. |
| **Prop Firm — Legitimate** | Attract more traders, differentiate from scam firms, build brand trust, reduce customer acquisition cost | Cooperate with verification (API access, data sharing), purchase analytics, dispute inaccurate data, market their verified status | Internal payout records, customer demographics, competitive positioning | **High alignment — with caveats.** Legitimate firms benefit from transparency. But they may resist sharing data that reveals unfavorable metrics (slow payout times in certain regions, high denial rates on technicalities). Alignment is conditional on the scoring methodology being perceived as fair. |
| **Prop Firm — Marginal/Bad** | Maintain appearance of legitimacy as long as possible, extract maximum challenge fees before exit or exposure | Refuse cooperation, submit fake positive data, organize astroturf reviews, threaten legal action, game any metrics PropVerify publishes | Internal knowledge of their own insolvency risk, awareness of community sentiment | **Adversarial.** These firms have every incentive to undermine PropVerify's credibility or game its metrics. They are the primary threat actors in the incentive system. |
| **Affiliates** | Maximize commission revenue by driving traders to firms that pay the highest referral fees | Promote firms, create content, manage communities, influence trader decisions | Commission structures, conversion data, firm marketing materials | **Misaligned.** Affiliates profit from opacity. PropVerify's transparency directly threatens their business model. Expect active hostility from affiliate networks: discrediting PropVerify, promoting alternative tools, lobbying firms not to cooperate. Some may pivot to promoting PropVerify if it gains traction (switching from firm affiliates to PropVerify referral). |
| **Community Influencers** (Discord admins, YouTubers, Twitter/X traders) | Build audience, maintain credibility, monetize attention (often via undisclosed affiliate deals) | Promote or discredit PropVerify, share data, endorse or attack the platform | Community sentiment, insider firm knowledge, affiliate income | **Mixed.** Influencers with genuine credibility benefit from PropVerify (it validates their recommendations). Influencers with undisclosed affiliate deals are threatened by it. The key: make PropVerify a tool influencers use to enhance their credibility, not a competitor to their audience. |
| **PropVerify (the platform itself)** | Build a sustainable business by accumulating the most trusted prop firm intelligence dataset; generate B2B + B2C revenue without compromising trust | Set scoring algorithms, design incentive mechanisms, moderate content, sell B2B services, gate premium features | All submitted data, aggregate patterns, firm cooperation status, user behavior | **Self-alignment is the hardest problem.** PropVerify's revenue (B2B firm services) creates a structural conflict with its trust mission (independent ratings). The incentive system must make it architecturally impossible — not just policy-prohibited — for payment to influence scores. |

### Misalignment Summary

The three critical misalignments that the incentive system must address:

1. **Traders have weak incentives to contribute data.** Evaluators (70% of users) have nothing to contribute. Veterans and Monitors have data but face friction costs (time, privacy, trust). The system must make contribution feel valuable, low-friction, and safe.

2. **Bad firms have strong incentives to game the system.** If PropVerify trust scores influence trader decisions (and therefore firm revenue), the incentive to manipulate scores is proportional to the revenue at stake — potentially millions per firm. The gaming budget for a medium-sized firm could easily exceed PropVerify's entire anti-fraud budget.

3. **PropVerify's own revenue model creates conflict.** Firms pay PropVerify for analytics and verification processes. Trust scores must be independent of payment. This is not just an ethical principle — it is the existential differentiator. One credible accusation of pay-to-play destroys the entire value proposition.

---

## 2. Core Incentive Mechanisms

### Design Philosophy

The operating instructions are clear: start with desired behaviors, not reward mechanisms. The three behaviors PropVerify needs most, in priority order:

1. **Traders submit verified payout evidence** (the data flywheel)
2. **Submitted data is honest and accurate** (quality assurance)
3. **Traders return and engage over time** (retention for monitoring and community)

For each behavior, I design the simplest mechanism that makes it optimal for the actor. No tokens. No complex point economies. Complexity is the enemy of adoption and the friend of exploitation.

### Mechanism 1: Verified Contributor Status (Data Contribution)

**Desired Behavior**: Traders submit verified payout evidence (screenshots, bank receipts, API connections) for firms they have used.

**How It Works**:
- Any registered trader can submit a "payout report" for a firm. A payout report includes: firm name, payout amount (range, not exact), payout time (days from request to receipt), evidence type (screenshot, bank statement, API-verified), and an optional text review.
- Evidence is classified into four internal tiers (with three user-facing labels):
  - **Tier 1 — Self-Reported** (User label: "Community Reported"): Text-only claim, no evidence. Counted in aggregate statistics but not individually displayed and weighted at 0.2x.
  - **Tier 2 — Screenshot-Verified** (User label: "Community Reported"): Platform dashboard screenshot or email confirmation uploaded, reviewed by PropVerify's verification pipeline (automated checks + human review for edge cases). Weighted at 0.5x. Screenshots are easier to fabricate than bank documents; this reduced weight reflects the Security Specialist's evidence integrity findings.
  - **Tier 3 — Document-Verified** (User label: "Document Verified"): Bank statement or official firm withdrawal confirmation with verifiable headers uploaded. Bank statements have standardized formats, institutional watermarks, and can be cross-referenced against known bank templates. Weighted at 1.0x.
  - **Tier 4 — API/Crypto-Verified** (User label: "PropVerify Verified"): Trader connects their trading account via cTrader Open API, MetaApi (MT4/MT5), or firm-specific API. Payout data is pulled programmatically. Alternatively, blockchain transaction verification for crypto payouts. Weighted at 2.0x.
- The 4-tier internal weighting gives the algorithm granularity, while the 3 user-facing labels ("Community Reported," "Document Verified," "PropVerify Verified") keep the UX simple.
- Traders who submit at least 1 Tier 2+ report earn **Verified Contributor** status, displayed as a badge on their profile and all their reviews.

**Why It's Optimal for Actors**:
- **For Kofi (Burned Veteran)**: Submitting a verified negative experience gives his warning credibility. His review carries a "Verified Contributor" badge that distinguishes it from anonymous complaints. He gets what he wants: his story believed and amplified. This is a status incentive, not a monetary one — and status incentives are more durable because they can't be easily gamed without actually doing the work.
- **For Marcus (Scaling Pro)**: API verification is nearly zero-friction for Marcus (he already uses these APIs). His payout data flows automatically. In return, he gets a verified track record he can use for personal branding and a richer monitoring dashboard (his own data contributes to the aggregate he monitors). This is a self-serving contribution — the best kind of incentive alignment.
- **For Jessica (Newcomer)**: She has nothing to contribute yet. But she sees Verified Contributor badges on reviews, which helps her assess review credibility. When she eventually gets a payout (or doesn't), the system prompts her to verify her experience. The contribution moment is at the emotional peak — right after receiving (or being denied) a payout.

**Gaming Vectors**:
- Traders submit fake negative reports against firms they dislike or have no relationship with.
- Traders submit fake positive reports for firms that incentivize them (e.g., "submit a positive PropVerify review, get a $50 account credit").
- See Gaming Vector Analysis (Section 4) for countermeasures.

**Edge Cases**:
- Trader submits evidence from a closed/defunct firm: Accept it. Historical data on collapsed firms is valuable for pattern analysis and builds credibility.
- Trader submits evidence for a firm not yet listed: Accept it and create a stub profile. This is how PropVerify discovers new firms organically.

### Mechanism 2: Cross-Referencing Verification Pipeline (Quality Assurance)

**Desired Behavior**: Submitted data is honest, accurate, and resistant to coordinated manipulation.

**How It Works**:
- No single submission is taken at face value. Every data point is cross-referenced against other signals before it affects a firm's trust score.
- **Document verification pipeline**:
  1. Automated checks: metadata analysis on screenshots (EXIF data, pixel analysis for editing artifacts, consistency of dates/amounts with known firm payout patterns), bank statement format validation against known templates for major banks in key geographies.
  2. Cross-reference: Does this trader's claimed payout timeline match aggregate payout timelines from other verified submitters for the same firm in the same period?
  3. Anomaly flagging: Sudden spikes in positive or negative submissions for a single firm trigger manual review. Specifically: if the 7-day submission volume for a firm exceeds 3x its 90-day rolling average, all new submissions for that firm enter a hold queue.
  4. Human review: Edge cases flagged by automated checks go to a review queue. At scale (10K+ users), this requires dedicated moderation staff.
- **API/Crypto verification pipeline** (Tier 4): Programmatic data is inherently higher quality (harder to fake than screenshots). API-verified and blockchain-verified data bypasses document checks but still undergoes cross-referencing.
- **Consensus weighting**: A firm's trust metrics are computed from the weighted aggregate of all submissions, not from any single data point. Outliers (submissions that deviate significantly from the consensus) are automatically downweighted using a trimmed mean approach — the top and bottom 10% of payout time reports for each firm are excluded from the displayed average.

**Why It's Optimal for Actors**:
- **For honest traders**: Their submissions are counted at full weight. They see their contribution reflected in firm scores. The system rewards truthfulness by making truthful submissions more influential (they align with the consensus).
- **For dishonest actors**: Their submissions are automatically downweighted if they deviate from the consensus. Coordinated attacks (multiple fake submissions) trigger anomaly detection. The cost of gaming scales with the number of honest participants — the more real data in the system, the harder it is to move the needle with fake data.

**Gaming Vectors**:
- A firm organizes 50 employees to create PropVerify accounts and submit glowing reviews.
- A disgruntled trader creates multiple accounts (Sybil attack) to submit negative reports.
- See Gaming Vector Analysis (Section 4) for countermeasures.

**Edge Cases**:
- New firm with only 3-5 submissions: Cross-referencing is impossible with small samples. Display a "Limited Data" label and do not compute a trust score until the firm reaches the minimum threshold (see Trust Score Algorithm, Section 3).
- Regional data gaps: A firm may have 200 verified payouts from EU traders and 0 from African traders. Display geo-specific data where available; make data gaps visible rather than hiding them.

### Mechanism 3: Monitoring Value Loop (Community Engagement & Retention)

**Desired Behavior**: Traders return regularly, track firm health, and contribute ongoing data as part of their monitoring routine.

**How It Works**:
- **Firm watchlist**: Any user can add firms to their watchlist. Free users get basic alerts (firm status changes, score changes >0.5 points). Pro subscribers get detailed alerts (payout time trend changes, rule modification detection, community sentiment shifts).
- **Payout timeline tracker**: Traders who submit payout reports can track their own payout history over time. This creates a personal value prop for contribution — "submit your payout data, get a personal analytics dashboard showing your payout trends across firms."
- **Community feed**: A real-time feed of verified events per firm — new verified payouts, payout delays, rule changes, community-flagged issues. This is the "Twitter for prop firm intelligence" — a reason to check PropVerify daily.
- **Rule change detection**: PropVerify's team monitors and normalizes firm rules (the Day One product). When a rule changes, all traders with that firm on their watchlist are notified. This is unique value that no other platform provides — and it's powered by PropVerify's own editorial effort, not community contribution.
- **Verified Contributor privileges**: Verified Contributors get access to granular data views (per-region payout breakdowns, payout time distributions, historical trend charts) that free users don't see. This creates a virtuous cycle: contribute data, get better data back.

**Why It's Optimal for Actors**:
- **For Marcus**: The monitoring dashboard replaces his personal spreadsheet. He gets better data than he could compile himself, and his contributions make the data better. The value loop is self-reinforcing.
- **For Kofi**: The watchlist alerts give him ongoing peace of mind about his current firm. If the firm starts showing warning signs, he knows before it's too late. The emotional value of this early warning system is enormous for someone who's been burned before.
- **For Jessica**: The community feed and firm watchlist give her a reason to return after making her initial choice. She bookmarks her chosen firm and checks in monthly. When she eventually receives a payout (or doesn't), the system prompts her to verify the experience.

**Gaming Vectors**:
- Users create watchlists but never contribute data (free-riding on others' contributions).
- This is expected and acceptable. Free-riders increase traffic volume (valuable for B2B pitch) and some will eventually convert to contributors.

**Edge Cases**:
- If monitoring alerts are too frequent, users disengage (alert fatigue). Calibrate: alerts only for meaningful changes (score change >0.5 points, payout time change >50%, rule modifications).
- If monitoring alerts are too rare, users forget PropVerify exists. Solution: weekly digest email for watchlisted firms, even if there are no changes ("Your 3 watched firms: no changes this week. Firm A: 12 new verified payouts.").

### Mechanism 4: Graduated Access Model (Revenue-Aligned Incentive)

**Desired Behavior**: Traders who get value from PropVerify contribute to the data flywheel or pay for premium access.

**How It Works**:
This is not a paywall. The core data (trust scores, basic payout counts, rule comparisons) is always free. But deeper data access requires either contribution or payment:

| Access Level | Requirement | Data Available |
|---|---|---|
| **Public** | No account needed | Trust scores, payout count, basic rule comparison, top-line metrics |
| **Registered** | Free account | Full rule comparison, community feed, firm watchlist (3 firms), basic alerts |
| **Verified Contributor** | Submitted 1+ Tier 2+ payout report | Geo-specific payout data, payout time distributions, historical trends, unlimited watchlist |
| **Pro Subscriber** | $9.99/month | Everything in Verified Contributor + advanced alerts, trend analysis, portfolio view, priority support |
| **Elite Subscriber** | $24.99/month | Everything in Pro + API access, investigation reports, verified trader badge for personal branding |

**Why It Works**:
- The "Verified Contributor" tier creates a **non-monetary payment option**. Traders who can't or won't pay $9.99/month can earn premium access by contributing data. This solves the emerging market monetization problem (Kofi in Ghana won't pay $10/month, but he will submit his payout evidence if it unlocks better data).
- Pro/Elite subscriptions serve Marcus and other high-value traders who prefer to pay rather than submit manually (their API connections auto-contribute data anyway).
- The graduated model means every user has a path to deeper data — either through contribution or payment. No one is locked out entirely.

**Critical Design Constraint**: The free tier must be valuable enough to drive SEO traffic and first-visit aha moments. If gating is too aggressive, user acquisition dies. The rule comparison engine (Day One product) is always fully free. Payout data gating starts only after the data flywheel is spinning (Day Two).

### Mechanism 5: Firm Verification Paths — B2B Firewall Resolution (Post-Challenge Addition)

**Context**: The Security Specialist identified a critical breach vector in the B2B firewall: if paying for a "Verification Process" ($5-25K) is the only way for a firm to earn "Verified" status, and verified status influences trust scores, then payment creates an indirect path to higher scores — breaching the firewall through the back door.

**Resolution Principle**: Firm verification must be achievable through three independent paths, at least two of which are free.

| Path | Cost to Firm | How It Works | Score Impact |
|---|---|---|---|
| **Path 1: Trader-Driven (Free)** | $0 | When a firm accumulates 30+ Tier 3+ payout reports from 20+ distinct Verified Contributors, the firm automatically earns "Community Verified" status. No firm action required. | Indirect only: the payout data itself feeds the trust score, not the label. |
| **Path 2: Self-Service API (Free)** | $0 | Firm opens API access (cTrader, MetaApi, or direct integration) so PropVerify can programmatically verify payouts. Firm completes a self-service onboarding form. | Same as Path 1: the API data feeds the trust score; the "API Verified" label is descriptive, not a score input. |
| **Path 3: Paid Audit (Fee-Based)** | $5K-$25K/year | PropVerify conducts an in-depth audit of the firm's operations: payout processes, financial reserves, rule enforcement consistency, support quality. The firm receives a detailed report and a "PropVerify Audited" badge. | **ZERO additional score impact beyond what Paths 1-2 would produce.** The audit badge is a marketing asset for the firm, NOT a score input. |

**Critical design constraints**:

1. **The "PropVerify Audited" badge is VISUALLY AND SEMANTICALLY DISTINCT from the trust score.** It appears on the firm profile as a separate element ("This firm has completed a PropVerify operational audit") — not as a component of the trust score algorithm. The trust score algorithm has no input for "audit status." It only sees payout data, rule clarity, operational signals, and community ratings — all of which are available through free paths.

2. **The audit does NOT generate payout verification data.** The firm's payout data reaches the trust score through the same channels as every other firm — trader submissions and API connections. The audit process produces no artifacts that enter the scoring pipeline.

3. **Speed of badge display vs. speed of score change are decoupled.** A firm can get its "PropVerify Audited" badge in 2-4 weeks. But its trust score changes only when organic data (trader submissions, API-verified payouts) accumulates — exactly the same pace as non-paying firms.

**Why firms will still pay $5-25K for the audit**:
- **Speed of marketing badge**: The free path (Path 1) requires accumulating 30+ reports from 20+ traders, which could take months. The paid audit badge is available in 2-4 weeks — but it's a marketing badge, NOT a score accelerant.
- **Depth of analysis**: The paid audit covers financial reserves review, operational process assessment, and support quality audit — useful for a firm's own internal improvement.
- **Competitive signaling**: A "PropVerify Audited" badge signals willingness to open books to independent scrutiny.
- **B2B analytics access**: The package includes the analytics dashboard (competitive benchmarks, trader sentiment, payout performance data) — a standalone product with independent value.

**Remaining correlation risk**: Firms that pay for audits are MORE LIKELY to also open API access (Path 2), creating an indirect correlation between payment and faster trust score improvement. Mitigation: automated quarterly correlation monitoring; if paying firms' scores improve faster, investigate whether the improvement is fully explained by data quality (API vs. screenshots) and publish findings transparently.

**Perception management**:
- Lead with free paths in all firm-facing communications.
- Publish real examples of firms that achieved verified status without paying.
- Publish quarterly correlation data (average score of paying vs. non-paying firms).
- Maintain at least one example of a paying firm with a mediocre trust score.
- Visual separation on firm profiles: trust score and audit badge never appear as a combined element.

---

## 3. Trust Score Algorithm Design

### Philosophy

The trust score is PropVerify's core product. It must be:
1. **Transparent**: Methodology published. Any user can understand how a score is computed. Opaque scores (like Yelp's) invite suspicion.
2. **Resistant to manipulation**: No single actor can meaningfully move a score without a coordinated, detectable effort.
3. **Meaningful with sparse data**: Scores must degrade gracefully when data is limited (not hallucinate confidence).
4. **Independent of payment**: Whether a firm pays PropVerify for analytics has zero influence on their score. This is enforced architecturally, not by policy.

### Score Components — Adaptive Weight Structure

**Post-challenge reconciliation**: The Systems Architect and Incentive Designer initially proposed different weight structures. The discrepancy existed because the architect designed for Day One (no payout data) while the incentive designer designed for Day Two (payout data available). The reconciled design uses an **adaptive weight structure** that evolves per-firm as data becomes available.

#### Day One Weights (Applied when a firm has < 20 Tier 3+ payout reports)

| Component | Weight | Data Sources | Update Frequency |
|---|---|---|---|
| **Rule Clarity** | 35% | PropVerify's editorial rule analysis, community-reported rule interpretations, rule change frequency | Updated when rules change (checked weekly) |
| **Community Rating** | 25% | Verified reviewer submissions (structured ratings) | Rolling 90-day window, updated weekly |
| **Operational Stability** | 25% | Firm age, platform diversity (cTrader + MT5 = more stable than MT5-only), payout volume trends from public sources, regulatory status, transparency signals | Rolling 180-day window, updated weekly |
| **Support & Communication** | 15% | Community-reported support response times, support quality ratings, dispute resolution outcomes | Rolling 90-day window, updated weekly |

**Day One Trust Score** = (0.35 x Rule Clarity) + (0.25 x Community Rating) + (0.25 x Operational Stability) + (0.15 x Support & Communication)

**Why these weights for Day One**: Rule Clarity is the only high-confidence, PropVerify-controlled data source at launch. Community Rating is weighted below the architect's original 30% because early reviews are sparse and subject to selection bias — weighting them higher amplifies noise. Transparency signals (whether a firm publishes key data) are folded into Operational Stability rather than being a standalone 20% weight, because "having a stats page" is a binary, easily gameable signal. Support & Communication is retained because traders check this early and community-reported signals are available from Day One.

#### Day Two Weights (Applied when a firm has >= 20 Tier 3+ payout reports)

| Component | Weight | Data Sources | Update Frequency |
|---|---|---|---|
| **Payout Reliability** | 35% | Verified payout reports (Tier 3+4), payout denial reports, API-verified payouts | Rolling 90-day window, updated daily |
| **Rule Clarity** | 20% | PropVerify's editorial rule analysis, community-reported rule interpretations, rule change frequency | Updated when rules change (checked weekly) |
| **Operational Stability** | 20% | Firm age, platform diversity, payout volume trends, regulatory status, negative event history | Rolling 180-day window, updated weekly |
| **Payout Speed** | 10% | Verified payout time data from Tier 3+4 submissions | Rolling 90-day window, updated daily |
| **Community Rating** | 10% | Verified reviewer submissions | Rolling 90-day window, updated weekly |
| **Support & Communication** | 5% | Community-reported support response times, support quality ratings | Rolling 90-day window, updated weekly |

**Day Two Trust Score** = (0.35 x Payout Reliability) + (0.20 x Rule Clarity) + (0.20 x Operational Stability) + (0.10 x Payout Speed) + (0.10 x Community Rating) + (0.05 x Support & Communication)

**Key change from v1**: Payout Reliability (originally 40%) is split into Payout Reliability (35%) + Payout Speed (10%). A firm that pays 100% of the time but takes 20 days is different from one that pays 95% of the time in 2 days — these are distinct risk dimensions. Community Rating decreases from 25% to 10% as harder evidence accumulates.

#### Transition Mechanism

The weight structure shifts automatically when a firm crosses the **20 Tier 3+ payout report threshold**. Below that threshold, Day One weights apply. Above it, Day Two weights phase in over a **30-day linear blend** to avoid score discontinuities. This means different firms can be on different weight schedules — a firm with 200 verified payouts gets Day Two weights while a new firm with 5 reports gets Day One weights. This is correct behavior: weight the data you have, not the data you wish you had.

Each component is scored on a 0-10 scale.

### Computation Method — Component Details

#### Payout Reliability (Day Two: 35%)

```
Payout Reliability Score = f(payout_success_rate, denial_rate, geo_coverage)
```

- **Payout success rate**: (verified successful payouts) / (verified successful + verified denied payouts). Weighted by evidence tier (Tier 4 at 2x, Tier 3 at 1x, Tier 2 at 0.5x, Tier 1 at 0.2x).
- **Denial rate**: Verified payout denials as a percentage of all payout submissions. Adjusted for whether denials were for clear rule violations vs. ambiguous interpretations.
- **Geo coverage**: Does the firm have verified payouts from multiple regions? A firm with 200 EU payouts and 0 African payouts has a coverage gap that is flagged (not scored down, but made visible).

Minimum data threshold: **20 Tier 3+ payout reports in the last 90 days** to activate this component. Below this threshold, Day One weights apply (no Payout Reliability component).

#### Payout Speed (Day Two: 10%)

```
Payout Speed Score = f(avg_payout_time, payout_time_trend, payout_time_variance)
```

- **Average payout time**: Compared against industry benchmark (currently ~5 business days for top firms). Firms faster than benchmark score higher.
- **Payout time trend**: Is the payout time increasing, stable, or decreasing over the 90-day window? An increasing trend is a warning signal and penalizes the score.
- **Payout time variance**: Firms with unusually high variance in payout times (e.g., 2 days some months, 15 days others) are flagged for potential strategic timing (see Gaming Vector 3).

#### Rule Clarity (Day One: 35%, Day Two: 20%)

```
Rule Clarity Score = f(terminology_standardization, ambiguity_count, rule_change_frequency, community_interpretation_disputes)
```

- **Terminology standardization**: Does the firm use standard industry terms or proprietary jargon? Scored by PropVerify's editorial team during rule normalization.
- **Ambiguity count**: Number of rules where the plain-language interpretation is unclear or where PropVerify's editorial team identifies multiple valid interpretations.
- **Rule change frequency**: Firms that change rules frequently (especially mid-challenge or mid-funded-period) score lower.
- **Community interpretation disputes**: If verified traders report that a rule was enforced differently than its written interpretation, this lowers the clarity score.

This component is largely editorial (PropVerify-controlled), which means it's available from Day One and is resistant to external gaming.

#### Operational Stability (Day One: 25%, Day Two: 20%)

```
Operational Stability Score = f(firm_age, platform_diversity, payout_volume_trend, regulatory_status, negative_event_history, transparency_signals)
```

- **Firm age**: Longer-operating firms score higher (diminishing returns after 3 years).
- **Platform diversity**: Firms operating on multiple platforms (cTrader + MT5 + DXtrade) are less vulnerable to platform-specific disruption (MetaQuotes crackdown lesson).
- **Payout volume trend**: Is the firm's total payout volume growing, stable, or declining? A sharp decline is a warning signal.
- **Regulatory status**: Firms with regulated broker affiliations (e.g., FTMO-OANDA) or operating in licensed jurisdictions score higher.
- **Negative event history**: Past regulatory actions, community-reported payout freezes, or ownership changes lower the score with decay over time (events older than 12 months are weighted at 50%).
- **Transparency signals**: Whether the firm publishes key operational data (payout statistics, trader counts, etc.). This is a minor input within Operational Stability, NOT a standalone weighted component — a firm cannot earn a significant score boost just by publishing a stats page with unverifiable numbers.

#### Community Rating (Day One: 25%, Day Two: 10%)

```
Community Rating Score = f(avg_structured_rating, rating_volume, reviewer_diversity)
```

- Based on structured ratings from Verified Contributors (star ratings for specific dimensions, not free-text sentiment analysis).
- Weighted by reviewer tier and contribution history.
- Reviewer diversity: ratings from a broader base of distinct Verified Contributors are weighted higher than ratings from a small number of accounts.

#### Support & Communication (Day One: 15%, Day Two: 5%)

```
Support Score = f(avg_response_time, resolution_satisfaction, rule_change_notification, dispute_handling)
```

- Based primarily on community-reported data from Verified Contributors.
- Structured ratings (not free-text sentiment analysis — too noisy and gameable at low volumes).
- This component's weight decreases from 15% to 5% in Day Two because harder evidence (payout data) provides stronger signals about firm quality than self-reported support ratings.

### Anti-Manipulation Measures

1. **Architectural separation of scores from revenue**: The trust score computation module has no access to the B2B customer database. These are separate services with no shared data layer. A firm's payment status cannot influence their score because the scoring system literally does not know who is paying. This is enforced in the codebase, not by policy.

2. **Minimum data thresholds**: Scores are not displayed until a firm has sufficient data (20+ Tier 2+ reports for Payout Reliability). This prevents a single coordinated submission wave from establishing a score.

3. **Temporal smoothing**: Scores use rolling windows (90-day for payout data, 180-day for stability). A burst of positive or negative submissions in a single week cannot dominate the score — the rolling window dilutes short-term manipulation.

4. **Trimmed mean for numerical inputs**: The top and bottom 10% of payout time reports are excluded from the average. This prevents outlier injection (e.g., submitting a fake "1 day payout" claim to pull down the average).

5. **Source diversity requirement**: A firm's Payout Reliability score requires submissions from at least 10 distinct Verified Contributors. If 90% of submissions come from 2 accounts, the score is flagged for review.

6. **Score change velocity limits**: No firm's trust score can change by more than 1.0 points in a single 7-day period, regardless of submission volume. This prevents both flash-mob manipulation and over-reaction to temporary events.

7. **Public methodology**: The scoring methodology is published in full. This is counterintuitive — publishing the formula makes it easier to game, right? No. It makes gaming detectable. If a firm's submissions are clearly optimized to max the formula (e.g., 50 identical 3-day-payout reports from new accounts), the community and PropVerify's analysts can see the pattern. Opacity protects the manipulator; transparency protects the system.

### Transparency vs. Opacity Trade-off

**Decision: Transparent methodology with opaque implementation details.**

- **Published**: Component weights, scoring logic, minimum thresholds, update frequency, data sources.
- **Not published**: Specific anomaly detection thresholds (e.g., the exact 3x submission volume trigger), Sybil detection heuristics, specific trimming percentages (the "10%" above is approximate — the actual implementation may vary). Publishing these would make evasion trivial.

This follows the approach of credit scoring (FICO publishes the factors that affect your score but not the exact model) and academic peer review (the criteria are known but the specific judgments are not pre-disclosed).

---

## 4. Gaming Vector Analysis

### Vector 1: Astroturfing by Firms (Coordinated Fake Positive Reports)

**Scenario**: A prop firm instructs employees, contractors, or affiliated traders to create PropVerify accounts and submit fabricated positive payout reports. The firm provides template screenshots or even real screenshots from a small number of genuine payouts, distributed across many accounts.

**Profitability for attacker**: High. A trust score improvement of 1-2 points could increase trader acquisition by 10-30%, translating to $100K-$1M+ in additional challenge fee revenue for a mid-size firm.

**Cost to system**: Extreme. If detected, damages PropVerify's credibility for all firms. If undetected, PropVerify becomes just another gameable review site.

**Countermeasures**:
1. **Account age and activity requirements**: Only accounts older than 14 days with at least 2 page views of different firms can submit reports. This increases the cost of creating shill accounts.
2. **Source diversity check**: If more than 30% of a firm's positive reports in a 30-day window come from accounts created within 7 days of each other, flag for manual review.
3. **Evidence forensics**: Automated screenshot analysis checks for: identical metadata across multiple submissions, editing artifacts, template matching (same screenshot with different crop/overlay). Bank statement analysis checks for formatting consistency with known bank templates.
4. **Cross-referencing against community data**: Compare submission patterns against data from Reddit, Discord, and other community sources. If PropVerify shows 50 glowing reviews but Reddit has 20 complaint threads in the same period, flag the discrepancy.
5. **Whistleblower mechanism**: If a PropVerify user reports that a firm is incentivizing positive reviews (e.g., "$50 account credit for a positive PropVerify review"), investigate and publish findings. Make it costly for firms to run these campaigns by making detection a reputational catastrophe.

**Residual risk**: Medium. Sophisticated astroturfing (using real but selectively shared data, distributed over time, from accounts with organic-looking activity) is very difficult to detect. This is the hardest gaming vector to eliminate.

### Vector 2: Sybil Attacks (Fake Negative Reports)

**Scenario**: A disgruntled trader or competing firm creates multiple fake accounts to submit fabricated negative payout reports, dragging down a firm's trust score.

**Profitability for attacker**: Medium. A competitor firm could benefit from damaging a rival's score. A disgruntled trader gains revenge satisfaction.

**Cost to system**: High. False negatives are as damaging to PropVerify's credibility as false positives.

**Countermeasures**:
1. **Identity verification for Tier 2+ submissions**: Require email verification + phone number for account creation. Tier 2+ submissions require a unique, verified identity. This makes Sybil attacks expensive (each fake account needs a unique phone number).
2. **Evidence requirement for negative reports**: Negative payout reports (denials, excessive delays) must include evidence — a screenshot of the denial email, a timeline showing the delay. Self-reported-only negative claims are counted at 0.2x weight, limiting their impact.
3. **Anomaly detection**: A sudden spike in negative reports from new accounts triggers the same 3x volume threshold as positive spikes. Both directions are monitored equally.
4. **IP and device fingerprinting**: Multiple accounts from the same IP/device are flagged. Not blocked (shared IPs are legitimate in emerging markets), but flagged for additional scrutiny.
5. **Trimmed mean**: Even if 5-10 fake negative reports slip through, the trimmed mean (excluding top/bottom 10%) limits their impact on the displayed average.

**Residual risk**: Low-Medium. The evidence requirement for impactful submissions makes drive-by negative attacks low-impact. Sophisticated attacks (with fabricated evidence) are possible but costly.

### Vector 3: Score Manipulation via Strategic Timing

**Scenario**: A firm times its payout processing to maximize PropVerify scores. For example: process payouts fastest during high-submission periods (when many traders are reporting to PropVerify) and slower during low-submission periods. Or front-load fast payouts to new traders who are likely PropVerify users while delaying payouts to established traders who are less likely to report.

**Profitability for attacker**: Medium. This "Volkswagen emissions test" approach lets firms present their best behavior to the measurement system while behaving differently in practice.

**Cost to system**: High if undetected. It makes the trust score systematically biased toward the measured behavior, not the true behavior.

**Countermeasures**:
1. **API-verified data as the gold standard**: API connections provide continuous payout data, not point-in-time snapshots. A firm can't "game the test" if the test runs 24/7.
2. **Long rolling windows**: The 90-day rolling window means a firm can't game a single week and benefit for months. Consistent behavior over 90 days is hard to fake.
3. **Geo-disaggregated display**: Display payout metrics per region. If a firm pays EU traders in 2 days and African traders in 15 days, that's visible in the data.
4. **Trend analysis**: If payout times are 2 days during periods of high PropVerify submissions and 8 days during quiet periods, the trend analysis will show suspicious variance. Flag firms with unusually high variance in payout times.

**Residual risk**: Medium. This vector is hard to eliminate completely because it exploits the fundamental gap between observed behavior and true behavior. API verification is the best countermeasure, but not all firms will cooperate.

### Vector 4: Review Brigading via External Coordination

**Scenario**: A firm or community influencer coordinates a campaign on Discord/Telegram/Twitter: "Everyone go to PropVerify and rate [Firm X] 5 stars / submit your payouts right now!" This isn't fake data per se — real traders with real experiences — but the temporal coordination biases the sample toward the motivated subset.

**Profitability for attacker**: Medium. Doesn't require fake data, just coordination. A firm could offer a small incentive ("Submit your PropVerify review this week and enter to win a $10K account").

**Cost to system**: Medium. The data is real but the sample is not representative. The score temporarily reflects the experience of the most motivated subset (who may be disproportionately positive because the firm incentivized them).

**Countermeasures**:
1. **Score change velocity limits**: The 1.0 point per 7-day cap prevents brigading from causing a sudden score spike.
2. **Temporal smoothing**: The 90-day rolling window means a single-week brigade is diluted over 12 weeks.
3. **Anomaly detection**: The 3x submission volume threshold catches brigading directly. Flagged firms enter a manual review queue where PropVerify staff assess whether the spike reflects genuine data or coordinated action.
4. **Referrer tracking**: If 80% of submissions in a time window come from the same external link (Discord, Twitter), tag those submissions as "campaign-sourced" and analyze separately.
5. **Transparency**: If a brigading campaign is detected, PropVerify publishes a note on the firm's profile: "Unusual submission volume detected [date range]. Score may be temporarily elevated. Investigation pending." This turns brigading into a reputational liability for the firm.

**Residual risk**: Low-Medium. Brigading is detectable and the velocity limits cap its impact. The real risk is a sustained, low-level campaign that stays below detection thresholds.

### Vector 5: PropVerify Insider Manipulation (Self-Dealing)

**Scenario**: A PropVerify employee modifies a firm's score in exchange for payment, or PropVerify itself subtly adjusts the algorithm to favor paying B2B clients.

**Profitability for attacker**: High for the individual (bribery), high for PropVerify (retain B2B clients).

**Cost to system**: Existential. If PropVerify is caught manipulating scores for paying clients, the platform is finished. This is the Yelp scenario.

**Countermeasures**:
1. **Architectural separation**: The trust score engine operates as a separate service from the B2B customer management system. The scoring service has no access to the B2B client list. A developer cannot accidentally (or intentionally) add a "bonus_score_for_paying_clients" parameter.
2. **Audit trail**: Every score computation is logged with all inputs. Scores are cryptographically signed and timestamped. Any manual override requires a documented reason and is visible in the audit log.
3. **Published methodology with reproducibility**: Because the methodology is public, any user can approximately reproduce a firm's score from the published data. If PropVerify's displayed score deviates significantly from what the published formula produces, users (or journalists, or competitors) can flag the discrepancy.
4. **Periodic third-party audit**: Annually, engage an independent party to audit the scoring system for evidence of manual overrides, unexplained score deviations, or correlation between payment status and scores.
5. **Score override governance**: No single person can override a score. Score corrections require documented evidence and multi-person approval, logged in an immutable audit trail.

**Residual risk**: Low if architectural separation is implemented correctly. Medium if separation degrades over time due to engineering shortcuts or organizational pressure.

### Vector 6: Data Poisoning via Fake Firms

**Scenario**: An attacker creates a fake prop firm, generates fake payout evidence, and builds a high trust score on PropVerify. They then market this "highly rated" firm to attract trader challenge fees before disappearing.

**Profitability for attacker**: Very high. A PropVerify trust score becomes a weapon for scammers.

**Cost to system**: Extreme. PropVerify would be complicit in the scam — the trust score was the scam tool.

**Countermeasures**:
1. **Firm listing requires verification**: PropVerify does not auto-list firms. Firms must either be submitted by the PropVerify editorial team (who verify basic legitimacy: website, legal entity, operating history) or reach a threshold of community submissions (5+ independent traders submitting reports for the same firm name).
2. **Firm age weighting**: The Operational Stability component heavily weights firm age. A brand-new firm cannot achieve a high overall trust score regardless of payout report quality.
3. **"New Firm" label**: Firms less than 6 months old carry a prominent "New — Limited Track Record" label that cannot be removed regardless of score.
4. **Cross-referencing with industry data**: PropVerify's editorial team monitors new firm launches via industry sources (Finance Magnates, FPFX partner announcements, regulatory filings). Firms with no external footprint beyond their own website are flagged.

**Residual risk**: Low-Medium. The firm age weighting and editorial verification process make this attack slow and expensive. But a patient attacker with a 6-month horizon could still potentially execute it.

### Vector 7: Affiliate Sabotage

**Scenario**: Affiliate networks that profit from the current opaque ecosystem coordinate to undermine PropVerify — either by flooding it with fake data to destroy data quality, or by running social media campaigns discrediting PropVerify ("PropVerify is just another scam review site").

**Profitability for attacker**: Medium. Affiliates collectively earn millions from prop firm commissions. PropVerify threatens this revenue.

**Cost to system**: Medium-High. Reputational attacks are hard to counter, and data poisoning is hard to distinguish from legitimate submissions at scale.

**Countermeasures**:
1. **Data quality pipeline**: The cross-referencing verification pipeline (Mechanism 2) defends against data poisoning regardless of the attacker's motivation.
2. **Community trust building**: PropVerify's best defense against reputational attacks is demonstrated accuracy. If PropVerify's scores predict firm behavior (e.g., PropVerify flagged a firm's declining payout times 3 months before the firm collapsed), the platform's credibility is self-reinforcing.
3. **Transparency as armor**: PropVerify publishes its methodology, its revenue sources, and its editorial policies. Affiliate sites don't. When an affiliate site accuses PropVerify of bias, PropVerify can respond: "Our methodology is published. Our revenue sources are disclosed. Is theirs?"

**Residual risk**: Medium. Reputational attacks in an ecosystem already defined by low trust are dangerous. The best defense is demonstrating value over time.

---

## 5. Cold Start Bootstrap Strategy

The cold start problem is existential: PropVerify needs ~600 verified payouts across the top 20 firms before launch to be credible. Here is the strategy to get there.

### Phase 0: Pre-Launch Data Collection (Months -4 to 0)

**Target**: 600 Tier 2+ verified payout reports across the top 20 firms by volume.

**Channel 1: Direct Community Outreach (Target: 300 reports)**

- Identify and engage with 5-10 high-traffic prop trading Discord servers and Reddit communities (r/FundedTraders, r/PropTrading).
- Recruit a "Founding Verifier" cohort of 50-100 active community members who have payout history with multiple firms.
- Value proposition to Founding Verifiers: "Help build the first neutral prop firm database. Founding Verifiers get permanent Founding Contributor status (visible badge), lifetime free access to all premium features, and early access to PropVerify before public launch."
- Each Founding Verifier is asked to submit payout reports for 3-6 of their historical payouts. 100 verifiers x 4 reports each = 400 reports.
- **Why this works**: The burned veteran segment (Kofi persona) is actively motivated to contribute data — they want to warn others. They exist in these communities already. PropVerify is offering to amplify their voice. The Founding Contributor status is a permanent, exclusive status that early adopters value.
- **Risk**: Founding Verifiers may disproportionately submit negative experiences (selection bias). Mitigate by explicitly asking for both positive and negative payout experiences.

**Channel 2: Influencer Partnerships (Target: 150 reports)**

- Partner with 3-5 respected (non-affiliate or transparently affiliate) prop trading YouTubers or Discord admins.
- They promote a "PropVerify Verification Challenge": "Submit your payout proof and help us build the database."
- Incentive for influencers: Early access + "PropVerify Partner" badge + credited in PropVerify's launch materials as a founding contributor. No cash payment — cash would compromise neutrality perception.
- Target: 30-50 submissions per influencer campaign.

**Channel 3: Direct Trader Recruitment via Landing Page (Target: 150 reports)**

- Pre-launch landing page: "Have you received a prop firm payout? Verify it and help build the first neutral database."
- Promoted via targeted social media ads in key markets (Nigeria, India, UK, US) targeting prop trading interest groups.
- CTA: "Verify Your Payout" — leads to a simple upload form (firm name, payout amount range, evidence upload).
- This also serves as the A1 validation test: if fewer than 5% of visitors submit evidence, the core assumption is challenged.

### Phase 1: Launch with Hybrid Data (Months 0-3)

- Launch the Day One product (rule comparison engine) with the pre-collected payout data overlaid.
- Display the payout data prominently with clear labeling: "Based on [X] verified payout reports from [Y] contributors."
- For firms with fewer than 20 reports: display raw data (individual anonymized reports) rather than computed scores. Transparency about data sparsity builds trust.
- Actively prompt every new user who registers to submit their payout history: "Have you traded with any of these firms? Verify your experience in 2 minutes."

### Phase 2: Flywheel Acceleration (Months 3-6)

- By Month 3, the rule comparison engine should be driving organic SEO traffic (this is the Day One product that requires no community data).
- Convert organic traffic into data contributors using the Verified Contributor access model (Mechanism 4): "Unlock geo-specific payout data by submitting your own payout experience."
- Target: 100+ new Tier 2+ reports per month by Month 6.
- Launch API verification (Tier 3) for cTrader and MetaApi-compatible platforms. Marcus (Scaling Pro) persona adopts this immediately — it's zero-friction for him and provides ongoing data automatically.

### Phase 3: Self-Sustaining Flywheel (Months 6-12)

- Target: 500+ new Tier 2+ reports per month.
- At this point, the data flywheel should be self-sustaining: more data attracts more users, who contribute more data.
- Shift from active recruitment to passive collection: the system prompts users at the right moments (post-payout, post-denial) and the Verified Contributor access model provides ongoing incentive.

### Bootstrap Budget

| Channel | Estimated Cost | Expected Reports |
|---|---|---|
| Community outreach (Discord/Reddit engagement, staff time) | $5,000-$10,000 | 300 |
| Influencer partnerships (no cash, but staff time for coordination) | $3,000-$5,000 | 150 |
| Landing page + paid social ads | $10,000-$20,000 | 150 |
| **Total** | **$18,000-$35,000** | **600** |

This is a small budget relative to the existential importance of the cold start problem. If the $35,000 doesn't produce 600 reports, the core assumption (A1: traders will submit data) is likely wrong, and the product concept needs fundamental revision. This budget doubles as a validation test.

---

## 6. Behavioral Design Elements

### Design Principles

Every behavioral lever must pass the ethical test: does this mechanism serve the user's genuine interest, or does it manipulate them into behavior that only serves PropVerify? Dark patterns are not just unethical — they destroy trust, which is PropVerify's only product.

| Behavior Target | Persona | Psychological Lever | Mechanism | Ethical Assessment |
|---|---|---|---|---|
| **Submit first payout report** | Kofi (Burned Veteran) | Loss aversion + injustice motivation | Frame as "make sure what happened to you doesn't happen to others." Show the impact: "Your report helps X traders make safer decisions." | **Ethical**: Aligns with Kofi's genuine desire to warn others. |
| **Submit first payout report** | Marcus (Scaling Pro) | Self-interest + reciprocity | Frame as "contribute your data, get better aggregate data back." Show the personal analytics dashboard that populates with his data. | **Ethical**: Marcus gets direct value from contributing. Pure reciprocity. |
| **Connect API (Tier 3 verification)** | Marcus | Convenience + automation | One-click API connection. "Never manually submit again — your payouts are tracked automatically." | **Ethical**: Reduces friction for something Marcus would do anyway. |
| **Return after first visit** | Jessica (Newcomer) | Commitment + consistency | After Jessica compares firms, prompt: "Bookmark your shortlist. We'll alert you if anything changes." Creates a commitment device. | **Ethical**: Jessica genuinely benefits from alerts about firms she's evaluating. |
| **Return after choosing a firm** | Jessica | Endowment effect + anxiety reduction | "You chose Firm A. Track its health here. Latest data: 47 payouts this month, avg 3.1 days." Post-purchase anxiety is real; this addresses it honestly. | **Ethical**: Serves a genuine emotional need. |
| **Submit report after payout** | All traders | Peak-end rule + timing | Prompt the payout report submission at the emotional peak: immediately after a payout is received (joy) or denied (anger). The prompt appears in the natural workflow, not as a pop-up. | **Ethical if non-coercive**: The prompt should be ignorable. No guilt-tripping, no dark patterns. Just: "Got paid? Verify your payout in 60 seconds." |
| **Keep contributing over time** | Kofi, Marcus | Social proof + status | Show Verified Contributor count on each firm page: "412 verified traders have contributed data for this firm." Show contributor leaderboard (optional, opt-in). | **Ethical**: Visibility is opt-in. Status is earned through real contribution. |
| **Upgrade to paid tier** | Marcus | Value demonstration + loss aversion | Show a preview of premium data (blurred chart, "3 alerts you missed this week"). Make the free tier genuinely useful so the upgrade feels like an expansion, not a rescue from a broken free experience. | **Borderline**: Blurred data previews can feel manipulative. Preferred approach: show what premium data looks like with sample data, not blurred real data. |

### Persona-Specific Behavioral Journeys

**Kofi's Journey (Burned Veteran)**:
1. Lands on PropVerify via Google search ("is [firm that burned him] legit")
2. Sees the firm profile with low score or "Ceased Operations" label — validation
3. Sees "12 verified traders reported denied payouts" — his experience confirmed by others
4. Prompt: "Have you traded with this firm? Your experience helps others."
5. Submits Tier 2 report (screenshot of denial email) — catharsis + contribution
6. Earns Verified Contributor status — unlocks geo-specific data for the firm he's now researching
7. Finds a new firm with strong payout data in West Africa — high confidence
8. Adds new firm to watchlist — becomes a recurring user

**Jessica's Journey (Newcomer)**:
1. Lands on PropVerify via Google search ("best prop firm for beginners")
2. Uses rule comparison engine to shortlist 3-5 firms
3. Compares trust scores (where available) — feels more confident
4. Bookmarks shortlist, creates free account to save
5. Chooses a firm, adds it to watchlist
6. Returns weekly to check community feed for her firm
7. After 2-3 months, either receives payout or fails
8. If payout: prompted to verify — converts to Verified Contributor
9. If failure: prompted to share experience — may contribute to rule clarity data

**Marcus's Journey (Scaling Pro)**:
1. Discovers PropVerify via prop trading Twitter/X or Discord
2. Immediately sees monitoring dashboard as his spreadsheet replacement
3. Connects 3 firm accounts via API — instant Tier 3 verification for all
4. Gets automated payout tracking and trend alerts
5. Subscribes to Pro ($9.99/month) for advanced analytics
6. His data continuously feeds the system — zero-effort contribution
7. Shares PropVerify dashboard screenshots on social media — organic marketing
8. Over time, upgrades to Elite for API access and verified track record badge

---

## 7. System Dynamics at Scale

### At 100 Users (Pre-Launch / Founding Verifiers)

| Dynamic | State | Risk | Adaptation |
|---|---|---|---|
| Data quality | High (handpicked, motivated contributors) | Selection bias toward negative experiences (burned veterans over-represented) | Explicitly recruit positive-experience contributors; weight carefully |
| Gaming threat | Very low (not worth gaming a system nobody uses) | N/A | N/A |
| Trust scores | Not displayable (below minimum thresholds for most firms) | Empty data creates "why bother?" perception | Display raw reports instead of scores; emphasize data accumulation progress ("47 of 600 reports collected") |
| Revenue | Zero | Extended pre-revenue period drains founder resources | Keep burn rate minimal; this is a validation phase, not a scaling phase |
| Community dynamic | Tight-knit founding cohort | Founders may feel entitled to influence (e.g., "I was here first, my opinion should count more") | Establish from Day 1 that all Verified Contributors are equal in scoring weight. Founding status is a badge, not a power |

### At 10,000 Users (Months 6-12)

| Dynamic | State | Risk | Adaptation |
|---|---|---|---|
| Data quality | Moderate (mix of high-quality Tier 2/3 and low-quality Tier 1) | Quality dilution as less-motivated users submit low-effort reports | Tier weighting system ensures quality data dominates; increase automation of verification pipeline |
| Gaming threat | Moderate (some firms notice their score and try to influence it) | First astroturfing attempts; first Sybil attacks | Activate anomaly detection; first manual review hires; publish first "integrity report" showing data quality metrics |
| Trust scores | Displayable for top 20-30 firms; sparse for long tail | Users may extrapolate trust scores to firms with insufficient data | Clear "Insufficient Data" labeling; do not show a numerical score below the threshold |
| Revenue | Early B2C subscriptions ($20K-$50K/month); first B2B conversations | B2B conversion requires demonstrated user traction; chicken-and-egg with B2B validation | Use user growth metrics to pitch B2B; offer free analytics trials to first 5-10 firms |
| Community dynamic | Emerging contributors, some regulars, mostly one-time visitors | Free-rider problem becomes visible (many readers, few contributors) | Verified Contributor access model gates premium data behind contribution; this is the primary tool to convert readers to contributors |

### At 100,000 Users (Year 2-3)

| Dynamic | State | Risk | Adaptation |
|---|---|---|---|
| Data quality | High (large sample sizes, strong cross-referencing, active API connections) | Sophisticated gaming attempts by firms with large marketing budgets | Invest in data science team for advanced anomaly detection; introduce machine learning models for pattern recognition |
| Gaming threat | High (PropVerify scores now materially affect firm revenue) | Organized astroturfing, legal threats from poorly-scored firms, attempted bribery of PropVerify staff | Legal defense fund; whistleblower protection; expanded audit trail; third-party annual audit |
| Trust scores | Comprehensive for top 100+ firms; meaningful for most active firms | Score becomes a de facto industry standard, creating responsibility and liability | Legal review of score-related liability; insurance; stronger disclaimers ("information only") |
| Revenue | Meaningful B2C ($100K-$300K/month) + growing B2B ($200K-$500K/month) | B2B clients expect score influence in exchange for payment; sales team pressure to compromise independence | Hard architectural separation; sales team trained on the boundary; lose clients rather than compromise scores |
| Community dynamic | Active contributor community; power users; potential for moderation challenges | Toxic users, flame wars about firm ratings, firms sending employees to argue in comments | Community moderation team; clear code of conduct; structured reviews (not free-text arguments) |

### At 1,000,000 Users (Year 4+, if successful)

| Dynamic | State | Risk | Adaptation |
|---|---|---|---|
| Data quality | Very high (massive sample sizes; statistical significance for even long-tail firms) | Data abundance creates complacency; quality checks may degrade under volume | Maintain verification standards; don't reduce quality thresholds just because volume is high |
| Gaming threat | Very high, but also very expensive to execute | State-level actors (firms with $100M+ revenue defending their scores); coordinated legal attacks; regulatory scrutiny of PropVerify itself | Regulatory engagement (proactively align with FCA, CFTC); expanded legal team; insurance; potential industry association membership |
| Trust scores | Industry standard; referenced by regulators, journalists, firms themselves | "PropVerify effect" — firms optimize for the score rather than for genuine quality (Goodhart's Law: when a measure becomes a target, it ceases to be a good measure) | Periodically revise methodology; add unmeasurable components (e.g., surprise audits, mystery shopper payout requests); maintain editorial judgment alongside algorithmic scoring |
| Revenue | Strong B2C + B2B + potential data licensing | Platform dependency creates regulatory risk (could PropVerify be classified as a rating agency?) | Proactive legal positioning; engage with regulators before they engage with you |
| Community dynamic | Self-governing community; user-generated content; potential for governance questions | Community capture (small group of power users disproportionately influence platform); demands for governance/voting rights | No community governance of scores (scores are algorithmic, not voted). Community governance of community features (forum rules, featured reviews) only. |

### Phase Transitions (Critical Inflection Points)

1. **~500 users**: Trust scores become displayable for first firms. This is the credibility threshold — before this, PropVerify is a comparison tool; after this, it's a verification platform.

2. **~5,000 users**: First gaming attempts. The system must survive its first adversarial test. If gaming is successful and visible, early adopters lose trust permanently.

3. **~50,000 users**: PropVerify scores begin to influence firm revenue. This is the point where the B2B conflict of interest becomes acute. The architectural separation must be rock-solid by this point.

4. **~200,000 users**: Regulatory attention becomes likely. PropVerify may need to register as a financial information provider or comparable designation. Legal preparation should begin well before this threshold.

5. **~500,000+ users**: Goodhart's Law territory. Firms optimize for PropVerify's algorithm rather than for genuine quality. The scoring methodology must evolve to stay ahead of optimization.

---

## 8. Sensitivity Analysis

### What If Key Assumptions Are Wrong?

| Assumption | If Wrong by 2x (Optimistic) | If Wrong by 2x (Pessimistic) | If Wrong by 10x (Catastrophic) | System Response |
|---|---|---|---|---|
| **A1: 5% payout submission rate** | 10% submit — data flywheel spins faster, cold start resolved in 2 months instead of 4 | 2.5% submit — cold start takes 8+ months, data sparsity persists; need to increase incentives | 0.5% submit — product concept is fundamentally flawed; traders won't contribute data voluntarily | At 2.5%: Double down on API verification (removes submission friction) and Verified Contributor premium access (increases incentive). At 0.5%: Pivot to editorial-only model (PropVerify staff conducts verification through mystery shopping and public data analysis, no community data). |
| **A7: Community data scales without quality degradation** | Quality improves with scale (more cross-referencing, better anomaly detection) | Quality degrades 2x — 10% fake/low-quality submissions slip through | Quality degrades 10x — system is flooded with garbage data, trust scores become meaningless | At 2x degradation: Increase Tier 2/3 requirements; hire more human reviewers; tighten anomaly detection thresholds. At 10x: Gate all submissions behind API verification (Tier 3 only); eliminate self-reported and screenshot data entirely. |
| **A11: Users trust a platform that sells to firms** | Users trust the architectural separation; B2B revenue grows without hurting B2C trust | 50% of users cite B2B conflict as a reason not to trust PropVerify | 90% of users refuse to trust PropVerify because of B2B revenue | At 50%: Make the architectural separation more visible (real-time audit dashboard showing score independence). At 90%: Abandon B2B firm-facing revenue entirely; pivot to pure B2C + advertising model. |
| **A12: 600 verified payouts pre-launch** | 1,200 reports pre-launch — launch with comprehensive data for top 40 firms | 300 reports pre-launch — thin data, limited to top 10 firms | 60 reports pre-launch — effectively no data; launch as comparison-only | At 300: Launch with comparison engine (Day One) and display payout data as "Early Data — Growing" with raw report counts. At 60: Launch as comparison-only tool; defer payout verification to Phase 2. |
| **Cold start takes 2x longer** | Resolved in 2 months (favorable) | Takes 8 months instead of 4 — launch with thin data | Takes 40 months — by then competitors have closed the gap | At 8 months: Extend pre-launch period; increase community outreach investment; accept launching with Day One product only. At 40 months: The product concept doesn't work in this form. Pivot to B2B-only (sell verification services directly to firms, abandon consumer platform). |
| **Gaming intensity 2x higher than expected** | Gaming is low — current countermeasures are overkill (simplify) | Gaming is 2x more sophisticated — countermeasures are insufficient | Gaming is 10x — every major firm has a dedicated team trying to manipulate scores | At 2x: Hire dedicated data integrity team; increase automation of anomaly detection; consider blockchain-anchored audit trails for score computation. At 10x: Move to invitation-only verification (only PropVerify-vetted contributors can submit), sacrificing scale for integrity. |
| **B2B revenue: firms won't pay $2K-$100K** | Firms eagerly adopt — B2B revenue exceeds projections | Firms pay 50% less — B2B revenue is $1.5M Year 3 instead of $2.8M | Firms refuse entirely — zero B2B revenue | At 50% less: B2C becomes primary revenue; viable only if Monitor conversion exceeds 20%. At zero B2B: PropVerify is a lifestyle business (~$2M Year 3 B2C only) or must find alternative revenue (advertising, data licensing to financial institutions). |

### Key Sensitivity: The Trust Score Threshold Problem

The trust score algorithm requires minimum data thresholds before displaying scores. This creates a bootstrapping paradox:

- If thresholds are too high (e.g., 50 reports per firm): Most firms have "Insufficient Data" labels at launch, making PropVerify look empty and useless.
- If thresholds are too low (e.g., 5 reports per firm): Scores are statistically unreliable and easily manipulated, destroying credibility.

**Recommended approach**: Set thresholds at 20 Tier 2+ reports per firm, but display a "confidence level" alongside each score:

| Reports | Label | Display |
|---|---|---|
| 0-4 | No Score | "No verified data yet" |
| 5-19 | Early Data | Show raw reports (no computed score); "Based on [X] reports — contribute yours to improve accuracy" |
| 20-49 | Provisional Score | Show score with "Provisional" label and wide confidence interval (e.g., "7.2 +/- 1.5") |
| 50+ | Established Score | Show score with narrow confidence interval (e.g., "7.8 +/- 0.4") |
| 200+ | High Confidence | Show score without qualifier |

This approach is honest about data limitations and converts sparsity from a weakness into a call-to-action.

---

## 9. Red Team Summary

| Attack | Profitability | System Cost | Primary Mitigation | Residual Risk |
|---|---|---|---|---|
| **Astroturfing by firms (fake positive reports)** | HIGH ($100K-$1M+ in CAC savings) | EXTREME (credibility destruction) | Evidence forensics, source diversity checks, anomaly detection, community whistleblower mechanism | MEDIUM — sophisticated, slow-drip astroturfing is hard to detect |
| **Sybil attacks (fake negative reports)** | MEDIUM (competitor sabotage, revenge) | HIGH (false negatives damage trust) | Identity verification, evidence requirements for negative reports, anomaly detection, trimmed mean | LOW-MEDIUM — evidence requirements make high-impact attacks expensive |
| **Strategic timing by firms** | MEDIUM (game the measurement) | HIGH (systematic score bias) | API verification, long rolling windows, geo-disaggregated display, variance analysis | MEDIUM — fundamental gap between observed and true behavior |
| **Review brigading** | MEDIUM (coordinated but real data) | MEDIUM (sample bias) | Score velocity limits, temporal smoothing, referrer tracking, transparency notes | LOW-MEDIUM — detectable and impact-limited |
| **Insider manipulation** | HIGH (bribery, organizational pressure) | EXISTENTIAL | Architectural separation, audit trails, public methodology, third-party audit | LOW if architecture is correct; MEDIUM if it degrades |
| **Fake firm data poisoning** | VERY HIGH (scam enablement) | EXTREME (PropVerify becomes scam tool) | Editorial verification, firm age weighting, "New Firm" labels, cross-referencing | LOW-MEDIUM — attack is slow and expensive |
| **Affiliate network sabotage** | MEDIUM (industry-wide coordination) | MEDIUM-HIGH (reputational) | Data quality pipeline, demonstrated accuracy, transparency as defense | MEDIUM — reputational attacks in low-trust ecosystem are dangerous |

### Top 3 Vectors for Security Specialist Red-Teaming

1. **Astroturfing by firms**: The most profitable and hardest-to-detect vector. Need the Security Specialist to design the evidence forensics pipeline (screenshot metadata analysis, bank statement template matching, editing detection) and stress-test it against sophisticated fakes.

2. **Insider manipulation / architectural separation**: The most existential vector. Need the Security Specialist to validate the architectural separation design: can the scoring service truly be isolated from the B2B client database? What are the attack surfaces? How does this hold up under organizational pressure at scale?

3. **Data poisoning via fake firms**: Need the Security Specialist to threat-model the firm listing and verification process. What prevents a well-resourced scammer from building a fake firm with a high PropVerify score over 6 months?

---

## 10. Decisions and Recommendations

### Key Design Decisions Made

1. **No tokens, no complex point economy.** A simple reputation system (Verified Contributor status) is sufficient and far harder to game than a token economy. Tokens create velocity problems, speculative dynamics, and securities regulation risk — all for marginal incentive improvement over a well-designed status system.

2. **Transparent methodology, opaque implementation details.** Publish the scoring formula; keep the anomaly detection thresholds private. This balances user trust with gaming resistance.

3. **Graduated access, not hard paywalls.** Traders can earn premium access by contributing data (Verified Contributor) or by paying (Pro/Elite). This solves the emerging market monetization problem and aligns contribution incentives with access incentives.

4. **Minimum data thresholds with confidence labeling.** Don't display fake confidence. Show data limitations honestly and use sparsity as a contribution prompt.

5. **Architectural separation of scores from revenue is a hard technical constraint, not a policy guideline.** This is the single most important design decision in the entire incentive system.

### Open Questions for Other Agents

- **Systems Architect**: Can the scoring service architecture support **per-firm adaptive weights** (Day One vs. Day Two weights based on data availability per firm)? The scoring batch job needs to check each firm's data threshold before selecting weight vectors. Also confirm: does the 3-path firm verification design require any architectural changes to the proposed microservice separation?
- **Security Specialist**: The verification-as-proxy breach vector is now addressed by the 3-path design. Please validate that the "PropVerify Audited" badge creates **no indirect data path** into the trust score algorithm. Specifically: does the audit process generate any artifacts that could be stored in the public schema (which the trust score service CAN read)? Also: continue red-teaming the evidence forensics pipeline and fake firm data poisoning vector.
- **Legal Advisor**: Does the trust score algorithm create liability exposure? If PropVerify gives a firm a high score and that firm later collapses, are we liable? Does the Verified Contributor system create any data privacy obligations (GDPR, etc.) for submitted payout evidence?
- **Data Analyst**: What is the statistical confidence level for trust scores at different sample sizes? Is 20 Tier 3+ reports sufficient for a meaningful Payout Reliability score, or should the threshold be higher?
- **Growth Lead**: The cold start bootstrap strategy has a $18K-$35K budget. Is this realistic? What channels should we prioritize for Founding Verifier recruitment?
- **Domain Expert**: Are the Day Two trust score component weights (35% payout reliability, 20% rules, 20% stability, 10% payout speed, 10% community, 5% support) aligned with what traders actually care about? Would a trader weight these differently?

---

*Phase 2 deliverable — Incentive System Design v2.0 (Post-Challenge Revision). Incorporates reconciled trust score weights (adaptive Day One / Day Two structure), 4-tier evidence system, 3-path firm verification (B2B firewall resolution), and audit badge separation.*
