# Monitoring Specifications — PropVerify

**Version**: 1.0
**Author**: Data Analyst Agent
**Phase**: 2 (Verification & Incentive Design)
**Date**: 2026-02-23

---

## 1. Verification System Health Metrics

### 1.1 Evidence Submission Volume

| Metric | Definition | Granularity | Source | Refresh | Alert Threshold |
|---|---|---|---|---|---|
| **Total submissions / day** | Count of all payout reports submitted per calendar day, regardless of tier or status | Daily total | `payouts` table (`created_at`) | Real-time counter, daily rollup | < 5/day in first 3 months post-launch (flywheel stalling); > 10x 30-day average (possible brigading) |
| **Submissions by tier** | Count of submissions bucketed by evidence tier (Tier 1: Self-Reported, Tier 2: Screenshot, Tier 3: Document, Tier 4: API/Crypto) | Daily, per tier | `verifications.type` enum | Daily rollup | Tier 1 exceeds 60% of total for 14+ consecutive days (quality degradation) |
| **Submissions by firm** | Count of payout reports per firm per rolling 7-day window | Weekly, per firm | `payouts.firm_id` | Daily | Any single firm receives > 3x its 90-day rolling average in a 7-day window (possible manipulation — aligns with Incentive Designer's anomaly threshold) |
| **Submissions by geography** | Count of payout reports bucketed by submitter's country (from user profile or IP geolocation) | Weekly, per country | `users.country` or IP geolocation on `payouts` | Weekly rollup | Any geography contributing > 80% of a single firm's submissions (geographic concentration risk) |
| **Tier distribution trend** | % of submissions at each tier, tracked as a weekly time series | Weekly | Derived from submissions by tier | Weekly | Tier 4 (API/Crypto) fails to reach 15% of total submissions by Month 6 (API adoption lagging — critical because screenshots become unreliable) |

### 1.2 Verification Accuracy

| Metric | Definition | Source | Refresh | Target | Alert |
|---|---|---|---|---|---|
| **False positive rate (FPR)** | % of submissions that pass automated + manual review but are later determined to be fabricated (e.g., via community flag, cross-reference failure, or retrospective audit) | `verifications` table where `status` changed from `approved` to `revoked` | Monthly audit | < 5% at launch; < 2% by Month 12 | FPR > 8% for any single month |
| **False negative rate (FNR)** | % of submissions flagged as fraudulent by automated checks that are overturned by manual review (legitimate evidence incorrectly rejected) | `verifications` where `status` = `flagged` then overridden to `approved` in manual review | Monthly | < 15% at launch; < 8% by Month 12 | FNR > 20% for any single month (automated checks too aggressive; friction will drive away contributors) |
| **Auto-approval rate** | % of submissions that pass automated checks without manual review (fraud_score < 0.3 per technical architecture) | `verifications` where no manual review occurred | Daily | 60-80% (lower means too much manual work; higher means thresholds too loose) | < 40% (ops team overwhelmed) or > 90% (thresholds too loose) |
| **Manual review override rate** | % of manually reviewed submissions where the reviewer disagrees with the automated fraud score | Manual review outcomes vs. automated flags | Weekly | < 30% (automated system should be mostly correct) | > 40% sustained over 4 weeks (automated detection needs recalibration) |

**How to measure FPR**: FPR is the hardest metric to measure because false positives are only discovered retrospectively. Three detection mechanisms:

1. **Community flagging**: Users can flag a verified payout report as suspicious. Flagged reports enter a re-review queue. Track flag-to-revocation rate.
2. **Cross-reference failure**: When a new submission contradicts an existing verified submission (e.g., "Firm X paid me $5K on Jan 15" vs. another verified report showing "Firm X froze all payouts in January"), both are flagged for re-review.
3. **Quarterly random audit**: Sample 5% of approved verifications each quarter and re-evaluate with fresh eyes. This is the ground truth for FPR.

### 1.3 Evidence Processing Latency

| Metric | Definition | Target | Alert |
|---|---|---|---|
| **Submission-to-auto-check** | Time from evidence upload to completion of automated fraud checks | < 5 minutes (P95) | > 15 minutes (P95) |
| **Submission-to-verified (auto-approved)** | Time from upload to verified status for submissions that pass automated checks | < 10 minutes (P95) | > 30 minutes (P95) |
| **Submission-to-verified (manual review)** | Time from upload to verified status for submissions requiring manual review | < 48 hours (P95) | > 72 hours (P95) — manual review backlog growing |
| **Manual review queue depth** | Number of submissions awaiting manual review | < 50 at any time in first 6 months | > 100 (need more reviewers or better automation) |
| **Review queue age** | Age of the oldest item in the manual review queue | < 48 hours | > 72 hours |

### 1.4 Evidence Quality Distribution

| Metric | Definition | Target (Month 6) | Target (Month 12) |
|---|---|---|---|
| **Tier 1 (Self-Reported) %** | % of all submissions that are text-only | < 40% | < 25% |
| **Tier 2 (Screenshot) %** | % with screenshot evidence | 35-45% | 30-40% |
| **Tier 3 (Document) %** | % with bank statement or official document | 10-15% | 15-20% |
| **Tier 4 (API/Crypto) %** | % verified via API or blockchain | 5-15% | 20-30% |
| **Weighted evidence score** | Average evidence weight across all submissions (Tier 1=0.2, Tier 2=0.5, Tier 3=1.0, Tier 4=2.0) | > 0.5 | > 0.8 |

The weighted evidence score is the single most important quality metric. If it trends downward, the data flywheel is spinning faster but producing lower-quality data — a Pyrrhic victory.

### 1.5 Minimum Sample Size Analysis: Is 20 Tier 2+ Reports Sufficient?

**Short answer: 20 Tier 2+ reports is sufficient for a directionally useful Payout Reliability score, but NOT for a statistically confident one. The threshold should remain at 20 for display purposes (with a "Provisional" label) but confidence intervals must be shown.**

**Analysis**:

The Payout Reliability score is fundamentally a proportion estimate: what fraction of payouts from Firm X are successfully received? This is a binomial proportion problem.

For a binomial proportion estimate with sample size n:
- The 95% confidence interval width (using the Wilson score interval) is approximately `2 * 1.96 * sqrt(p*(1-p)/n)`
- At n=20 and a true success rate of 85% (typical for a decent firm), the 95% CI is approximately [63%, 96%] — a 33-percentage-point range.
- At n=50, the same scenario gives CI [72%, 93%] — a 21-point range.
- At n=100, CI [77%, 91%] — a 14-point range.
- At n=200, CI [80%, 89%] — a 9-point range.

| Sample Size (Tier 2+) | 95% CI Width (at p=0.85) | Can distinguish 85% from 70% firm? | Recommended Label |
|---|---|---|---|
| 10 | ~42 points | No | "Insufficient Data" — no score displayed |
| 20 | ~33 points | Barely | "Provisional" — score shown with wide CI |
| 50 | ~21 points | Yes, with moderate confidence | "Provisional" — score with narrower CI |
| 100 | ~14 points | Yes, with good confidence | Normal display |
| 200 | ~9 points | Yes, with high confidence | "High Confidence" |

**Recommendation**: Keep the 20-report threshold for initial score display, but:

1. **Display confidence intervals**, not just point estimates. A score of "7.2 +/- 1.5" communicates uncertainty honestly.
2. **Weight the evidence tiers**: 20 Tier 4 (API-verified) reports provide much higher confidence than 20 Tier 2 (screenshot) reports. Compute an "effective sample size" that accounts for tier quality: `effective_n = sum(tier_weight * count_per_tier)`. So 10 Tier 4 reports (10 * 2.0 = 20 effective) are equivalent to 40 Tier 2 reports (40 * 0.5 = 20 effective).
3. **Set the "established" threshold at 50 Tier 2+ (or effective_n >= 40)** where confidence intervals become narrow enough to distinguish meaningfully between firms.
4. **The 20-report threshold works for the transition from Day One to Day Two weights** — at this point, payout data should begin influencing the score, but it should not dominate until n is larger.

**Critical note**: The 20-report threshold assumes reports are from distinct contributors. If 15 of 20 reports come from 3 accounts, the effective sample size is closer to 3. The **source diversity requirement** (minimum 10 distinct contributors from the Incentive Designer's spec) is essential — without it, the sample size threshold is meaningless.

---

## 2. Incentive System Health Metrics

### 2.1 Contributor Conversion Funnel

| Metric | Definition | Source | Target (Month 3) | Target (Month 12) |
|---|---|---|---|---|
| **Registration rate** | Unique visitors → registered accounts | PostHog / analytics | 8-12% | 10-15% |
| **Contributor conversion rate** | Registered accounts → submitted at least 1 Tier 2+ payout report within 30 days | `payouts` joined with `users` | 5% (this IS the PMF metric from Phase 1: "Verified Payout Submission Rate") | 10% |
| **Verified Contributor rate** | Registered accounts with Verified Contributor status (1+ Tier 2+ report, any time) | `users.is_verified` | 3% | 8% |
| **API connection rate** | Registered accounts that have connected at least one trading platform API (Tier 4) | API connection records | 1% (Day Two feature) | 5% |
| **Paid conversion rate (Monitor segment)** | Registered accounts in Monitor segment → Pro/Elite subscriber | Stripe subscription data joined with `users.segment` | 15-20% of Monitors | 20-25% of Monitors |

### 2.2 Submission Rate by Persona

| Persona | Metric | Definition | Target | Alert |
|---|---|---|---|---|
| **Evaluator (Jessica)** | Submissions per Evaluator per quarter | Average payout reports submitted by users classified as Evaluator segment | 0.1-0.3 | If > 1.0 — possible misclassification or incentive design flaw (Evaluators shouldn't have much to submit) |
| **Monitor (Marcus)** | Submissions per Monitor per month | Average payout reports from Monitor-segment users | 1.5-3.0 (most via API auto-submission) | < 0.5 — Monitors aren't contributing; value loop broken |
| **Burned Veteran (Kofi)** | First submission within 7 days of registration | % of users who submit within first week (high urgency = Kofi persona) | 15-25% of first-week submitters | < 5% — emotional conversion moment not working |

**Segmentation method**: Users are classified by behavioral signals, not self-declaration:
- **Evaluator**: Has not submitted any payout report; primarily uses comparison/search features; account < 3 months old.
- **Burned Veteran**: First submission is a negative report (payout denied or delayed); high engagement with a single firm's profile before registration.
- **Monitor**: Has submitted 2+ reports across 2+ firms; uses watchlist/alerts; account > 3 months old.

### 2.3 Gaming Detection Signals

| Signal | Detection Method | Threshold | Action |
|---|---|---|---|
| **Submission velocity anomaly** | Z-score of daily submission count per firm vs. 90-day rolling mean | Z > 3.0 (i.e., more than 3 standard deviations above the mean) | Flag all submissions for that firm in the window for manual review; apply algorithmic dampening |
| **New account burst** | Count of submissions from accounts < 14 days old for a single firm in a 7-day window | > 5 submissions from new accounts for one firm in 7 days | Hold queue: submissions from new accounts for that firm enter manual review |
| **Single-firm reviewers** | % of a firm's positive Tier 2+ submissions from accounts that have ONLY submitted for that one firm | > 50% from single-firm accounts | Flag for astroturfing investigation; reduce weight of single-firm accounts |
| **IP/device clustering** | Count of distinct accounts submitting for the same firm from the same IP subnet (/24) or device fingerprint | > 3 accounts per IP subnet per firm per 30 days | Flag all accounts for Sybil investigation |
| **Evidence metadata clustering** | Perceptual hash similarity or EXIF metadata patterns across submissions for a single firm | > 3 submissions with perceptual hash similarity > 0.8, or identical device EXIF signatures from "different" users | Flag for fabrication investigation |
| **Temporal coordination** | Submissions for a single firm clustered within a narrow time window AND referred from the same external source | > 10 submissions within 2 hours with same referrer | Flag as potential brigading; apply velocity dampening |
| **Payout amount anomaly** | Submitted payout amounts that deviate from known firm payout distributions (e.g., a $50K payout from a firm with max $200K accounts at 80/20 split) | Amount > 2x the firm's estimated maximum reasonable payout | Flag for plausibility review |

### 2.4 Reward Distribution Analysis

| Metric | Definition | What It Tells Us | Target |
|---|---|---|---|
| **Verified Contributor unlock rate** | % of users who earn Verified Contributor status within 30 days of registration | Whether the contribution incentive is working | 3-5% of all registered users |
| **Contribution-to-premium conversion** | % of Verified Contributors who later upgrade to Pro/Elite | Whether contribution → value loop drives revenue | 15-25% |
| **Feature access by path** | % of premium data views from Verified Contributors (free via contribution) vs. Pro/Elite subscribers (paid) | Whether the graduated access model is balanced — too many free riders means revenue leakage; too few means contribution incentive is weak | 30-50% from Verified Contributors, 50-70% from paid |
| **Submission frequency after earning VC status** | Average submissions per month for users who already have Verified Contributor status | Whether contributors keep contributing after earning the badge, or stop once they have the status | > 0.5 submissions/month (ongoing contribution) |
| **Behavioral shift after paid conversion** | Submission rate before vs. after subscribing to Pro/Elite | Whether paying removes the incentive to contribute data | < 20% decline in submission rate post-conversion |

### 2.5 Cold Start Progress

| Metric | Definition | Target | Reporting |
|---|---|---|---|
| **Total Tier 2+ reports collected** | Running total of verified payout reports (Tier 2, 3, 4) | 600 by launch date | Daily counter, displayed on internal dashboard and optionally on pre-launch landing page ("Help us reach 600 verified payouts") |
| **Reports per channel** | Breakdown by acquisition channel (Community outreach, Influencer campaigns, Landing page) | 300 community, 150 influencer, 150 landing page | Weekly by channel |
| **Firms with coverage** | Number of distinct firms with at least 1 Tier 2+ report | 20 (top 20 by volume) by launch | Weekly |
| **Firms with score-ready data** | Number of firms with 20+ Tier 2+ reports (sufficient for Provisional score) | 5-10 by launch | Weekly |
| **Cost per verified report** | Total bootstrap spend / total Tier 2+ reports | < $58 per report ($35K budget / 600 reports) | Monthly |
| **Conversion rate (landing page)** | Visitors to landing page → submitted Tier 2+ report | > 5% (this is the A1 assumption test) | Weekly; if < 3% after $5K in ad spend, escalate to Growth Lead |
| **Founding Verifier recruitment** | Number of committed Founding Verifiers recruited from community | 50-100 | Weekly |
| **Founding Verifier completion rate** | % of recruited Founding Verifiers who actually submit 3+ reports | > 60% | Monthly |

---

## 3. Trust Score Health Metrics

### 3.1 Score Stability Index

| Metric | Definition | Computation | Target | Alert |
|---|---|---|---|---|
| **Per-firm score volatility** | Standard deviation of a firm's trust score over the trailing 30-day window (computed from `score_history`) | `stdev(overall_score)` from `trust.score_history` where `computed_at` > now() - 30 days | < 0.3 for firms with 50+ reports; < 0.8 for firms with 20-49 reports | Any firm with volatility > 1.0 over 30 days (something abnormal is happening) |
| **System-wide score stability** | Median per-firm volatility across all scored firms | Median of all per-firm volatilities | < 0.5 | Median > 0.8 (systemic instability — check for algorithm bugs or data quality issues) |
| **Computation-to-computation delta** | Average absolute change in trust scores between consecutive computation cycles | `avg(abs(new_score - old_score))` across all firms per cycle | < 0.1 (scores should be mostly stable between cycles) | > 0.3 average delta (something is injecting large changes across many firms — possible data quality issue or algorithm change) |

### 3.2 B2B Payment Correlation Monitoring

This is the single most important integrity metric for PropVerify. If there is ANY statistically significant correlation between B2B payment status and trust score changes, the business model is compromised.

| Metric | Definition | Method | Frequency | Alert |
|---|---|---|---|---|
| **Score-payment correlation coefficient** | Pearson correlation between `is_b2b_customer` (binary) and `30-day score change` | Pull firm list from `public.firms`; join with `b2b.firm_subscriptions` (this requires a dedicated monitoring role with cross-schema read access — see Section 5); compute correlation | Monthly | Correlation coefficient > 0.15 or p-value < 0.10 — investigate immediately |
| **Score trajectory by payment status** | Average score trajectory (slope of score over 90 days) for paying vs. non-paying firms | Group firms by B2B status; compute linear regression slope for each group; compare means | Monthly | Paying firms' average trajectory is statistically significantly better than non-paying firms (two-sample t-test, p < 0.05) |
| **Score change around payment events** | Average score change in the 30 days before and 30 days after a firm becomes a B2B customer | Event study methodology: t=0 is the date of first B2B payment; compute average score change in [-30, +30] window | Quarterly (as sample size grows) | Score improvement > 0.5 points in the 30 days post-payment (even if caused by correlation with API verification adoption, this LOOKS bad and must be investigated) |

**Implementation note**: This monitoring requires a dedicated PostgreSQL role (`monitoring_reader`) with read-only access to BOTH the `trust` schema and the `b2b` schema. This is the ONLY cross-schema query permitted, and it runs on a separate schedule (monthly), separate connection, and produces only aggregate statistics (never individual firm payment status linked to scores). The monitoring results should be published in PropVerify's quarterly transparency report.

### 3.3 Data Confidence Distribution

| Metric | Definition | Target (Month 6) | Target (Month 12) |
|---|---|---|---|
| **% of firms with "No Score" (0-4 reports)** | Firms in the database with fewer than 5 Tier 2+ reports | < 60% of tracked firms | < 40% |
| **% of firms with "Early Data" (5-19 reports)** | Firms with some data but below scoring threshold | 20-30% | 15-25% |
| **% of firms with "Provisional" score (20-49 reports)** | Firms with displayable but provisional scores | 10-15% | 15-25% |
| **% of firms with "Established" score (50+ reports)** | Firms with statistically meaningful scores | 2-5% (5-10 firms) | 10-20% (20-40 firms) |
| **% of firms with "High Confidence" (200+ reports)** | Firms with narrow confidence intervals | 0% | 2-5% (top 5-10 firms) |
| **Average data_confidence across scored firms** | Mean of `trust_scores.data_confidence` for all firms with scores displayed | > 0.3 | > 0.5 |

### 3.4 Score Manipulation Detection

| Detection Rule | Trigger | Action |
|---|---|---|
| **Large single-cycle move** | Any firm's score changes by > 2.0 points in a single computation cycle (before velocity limiting is applied) | Automatic hold: score change is NOT published; enters manual review queue; alert to ops team |
| **Sustained directional pressure** | A firm's score has moved in the same direction for 5+ consecutive computation cycles AND the total cumulative change exceeds 1.5 points | Flag for review: investigate whether the trend is organic (real improvement/decline) or driven by coordinated submissions |
| **Score recovery immediately after penalty** | A firm's score drops > 1.0 points then recovers > 0.8 points within 14 days | Flag for review: possible coordinated recovery campaign |
| **Score divergence from component expected value** | A firm's overall score diverges by > 1.5 points from what the component scores and weights would produce (indicates possible computation error or manual override) | Automated consistency check: recompute and compare; alert if divergence persists |

### 3.5 Per-Component Score Distribution

| Metric | Definition | What It Tells Us | Alert |
|---|---|---|---|
| **Component score variance** | Variance of each component's scores across all firms | Whether each component is producing meaningful differentiation | Variance < 0.5 for any component (component isn't differentiating firms — possibly poorly designed or data-starved) |
| **Component dominance ratio** | For each firm, the maximum component contribution (weight * score) divided by the overall score | Whether one component is dominating the overall score for many firms | Dominance ratio > 0.6 for > 50% of firms (a single component is overpowering the composite — weights may need rebalancing) |
| **Component correlation matrix** | Pairwise Pearson correlation between all component scores across firms | Whether components are measuring independent dimensions or are redundant | Any pair with correlation > 0.8 (components are redundant; consider merging or re-weighting) |
| **Payout Reliability vs. Community Rating divergence** | Absolute difference between Payout Reliability and Community Rating per firm (Day Two only) | Whether objective data (payouts) aligns with subjective ratings — large divergence may indicate gaming on one dimension | Divergence > 3.0 for any firm (investigate: is the community wrong, or is the payout data being gamed?) |

---

## 4. Anomaly Detection Framework

### 4.1 Detection Criteria by Gaming Vector

#### Vector 1: Astroturfing (Coordinated Fake Positive Reports)

| Signal | Detection Method | Lookback Window | Threshold | Confidence |
|---|---|---|---|---|
| Account age clustering | % of positive submissions from accounts < 30 days old | 14 days | > 40% of positive submissions from new accounts | Medium |
| Submission timing clustering | Coefficient of variation of submission timestamps | 7 days | CV < 0.3 (suspiciously regular) or burst of > 10 in 4 hours | High |
| Evidence metadata similarity | Pairwise perceptual hash distance and EXIF field matching | 30 days | > 3 pairs with similarity > 0.8 | High |
| Single-firm account concentration | % of contributing accounts that have only ever submitted for this one firm | 90 days | > 50% single-firm accounts | Medium |
| Reviewer behavioral homogeneity | Similarity of session patterns (page views before submission, time-on-site, navigation paths) | 30 days | Cluster analysis identifies > 5 accounts with > 0.9 behavioral similarity | Medium-High |

**Composite astroturfing score**: Weighted combination of all signals above. If composite > 0.7, escalate to manual investigation.

#### Vector 2: Sybil Attacks (Fake Negative Reports)

| Signal | Detection Method | Lookback Window | Threshold |
|---|---|---|---|
| IP/device fingerprint reuse | Count of distinct accounts submitting negative reports for the same firm from overlapping device fingerprints | 30 days | > 2 accounts per device fingerprint |
| Negative report burst | Z-score of negative submission rate vs. 90-day baseline | 7 days | Z > 2.5 |
| Evidence-free negative claims | % of negative reports that are Tier 1 (self-reported only) | 30 days | > 80% of negatives are Tier 1 (weight already reduced, but flag the pattern) |
| Account creation timing | Multiple new accounts created within 48 hours, all submitting negatives for the same firm | 14 days | > 3 new accounts targeting the same firm |

#### Vector 3: Algorithm Reverse-Engineering

| Signal | Detection Method | Lookback Window | Threshold |
|---|---|---|---|
| Systematic probing | Accounts submitting controlled variations (same firm, varying one attribute at a time) | 60 days | > 5 submissions from a single account varying a single attribute systematically |
| Post-update submission spikes | Increase in submissions targeting attributes that were recently re-weighted in an algorithm update | 14 days post-update | > 2x baseline submission rate for the updated component |
| Score-optimized submissions | Submissions that are statistically optimal for maximizing the published formula (e.g., payout times exactly at the threshold that maximizes the speed score) | 90 days | Distribution of submitted values has suspicious clustering at formula breakpoints |

#### Vector 4: Review Brigading (External Coordination)

| Signal | Detection Method | Lookback Window | Threshold |
|---|---|---|---|
| Referrer concentration | % of submissions in a time window from the same external referrer URL | 48 hours | > 60% from a single referrer |
| Social media mention spike | Surge in PropVerify mentions on Twitter/X, Reddit, Discord correlated with submission spike | 72 hours | Social mention volume > 5x baseline AND submission volume > 3x baseline for same firm |
| Velocity post-campaign | Submission rate immediately following a known firm marketing campaign | 7 days post-detection | Submission rate > 3x baseline |

#### Vector 5: Insider Manipulation

| Signal | Detection Method | Lookback Window | Threshold |
|---|---|---|---|
| Manual score overrides | Count and pattern of manual overrides in `score_audit_log` | 90 days | Any manual override (all require documented reason and multi-person approval) |
| Code changes to scoring logic | Git commits modifying `/scoring/**` files | Continuous | Any commit requires CODEOWNERS approval from non-sales reviewers |
| Cross-schema queries | Database audit logs showing queries from trust roles accessing b2b data or vice versa | Continuous | ANY cross-schema query (should be impossible; indicates role misconfiguration) |
| Score-billing data access correlation | Audit log entries showing the same user querying both trust and billing data in the same session | 30 days | Any instance |

#### Vector 6: Fake Firm Data Poisoning

| Signal | Detection Method | Lookback Window | Threshold |
|---|---|---|---|
| New firm rapid score growth | A firm listed < 6 months receiving submissions at > 2x the rate of established firms | 90 days | New firm in top 10% of submission velocity |
| Limited external footprint | Firm has high PropVerify data but minimal presence on Reddit/Discord/Twitter, Finance Magnates, or other industry sources | Quarterly check | High score (> 7.0) with zero independent external mentions |
| Contributor overlap with firm | > 30% of a firm's submitters have account activity patterns consistent with firm employees (login during business hours in firm's timezone, submissions only for this firm) | 180 days | Flag for editorial investigation |

#### Vector 7: Affiliate Sabotage (Data Flooding)

| Signal | Detection Method | Lookback Window | Threshold |
|---|---|---|---|
| System-wide noise injection | Sudden increase in Tier 1 (self-reported) submissions across many firms simultaneously | 7 days | Tier 1 volume > 5x 30-day baseline |
| Review quality degradation | Decline in average evidence tier across all submissions | 30 days | Weighted evidence score drops > 20% month-over-month |
| Coordinated negative sentiment | Negative reports distributed across many firms (not targeted at one) from new accounts | 14 days | > 20 negative Tier 1 reports from accounts < 7 days old across > 10 firms |

### 4.2 Alerting Cascade

```
LEVEL 1: AUTOMATED DETECTION
│
│  Anomaly detected by monitoring system
│  (runs on every trust score computation cycle AND hourly submission batch)
│
├── LOW SEVERITY (informational)
│   │  - Submission volume slightly above normal
│   │  - Minor score fluctuation
│   │  Action: Log to monitoring dashboard. No human action required.
│   │  Example: Firm receives 2x normal submissions but all from diverse, established accounts.
│
├── MEDIUM SEVERITY (investigation)
│   │  - Gaming vector signal > threshold but < critical
│   │  - Single anomaly signal triggered (not composite)
│   │  Action:
│   │   1. Alert posted to #monitoring Slack channel (or equivalent)
│   │   2. Assigned to on-call analyst within 24 hours
│   │   3. Analyst investigates and classifies: false alarm / confirmed / escalate
│   │   4. If confirmed: apply targeted countermeasure (algorithmic dampening, account flags)
│   │   5. Log resolution in investigation tracker
│
├── HIGH SEVERITY (intervention)
│   │  - Composite gaming score > 0.7 for any vector
│   │  - Multiple anomaly signals triggered simultaneously
│   │  - Score change > 2.0 points in single cycle
│   │  Action:
│   │   1. Automated hold: affected submissions quarantined; score changes held
│   │   2. Immediate alert to ops lead (PagerDuty or equivalent)
│   │   3. Investigation started within 4 hours
│   │   4. If confirmed: quarantine all affected submissions, recalculate scores,
│   │      flag firm profile with "Under review"
│   │   5. Resolution requires sign-off from ops lead
│
└── CRITICAL (existential)
    │  - B2B payment correlation detected
    │  - Evidence of insider score manipulation
    │  - Mass data poisoning affecting > 10% of firms
    │  Action:
    │   1. Automated freeze: ALL trust score updates halted system-wide
    │   2. Alert to CEO/founders immediately
    │   3. Investigation within 1 hour
    │   4. External audit triggered if insider involvement suspected
    │   5. Transparency report published within 7 days of resolution
```

---

## 5. Data Collection Requirements

### 5.1 Gaps in the Current Technical Architecture

The technical architecture (v1.1) specifies the core data model but is missing several data points required for the monitoring framework above. The following must be added:

| Missing Data | Where to Collect | Why Needed | Schema Location |
|---|---|---|---|
| **Referrer URL on submissions** | HTTP Referer header on the payout submission endpoint, stored with the payout record | Brigading detection (Vector 4) — need to know where submission traffic originates | `payouts.referrer_url` (new column) |
| **Device fingerprint per session** | Client-side fingerprinting library (e.g., FingerprintJS); hash stored with session | Sybil detection (Vector 2) — need to correlate accounts using same device | `user_sessions.device_fingerprint_hash` (new table or column on users) |
| **User geographic metadata** | IP geolocation at submission time (not just user profile country, which can be faked) | Geographic anomaly detection; geo-specific data quality | `payouts.submission_ip_country` (new column, derived from IP at submission time) |
| **Submission navigation path** | PostHog / analytics event tracking: sequence of pages visited before submitting evidence | Behavioral homogeneity detection for astroturfing | Analytics layer (PostHog), not in primary DB |
| **Account creation source** | UTM parameters or referral tracking on registration | Cold start channel attribution; Sybil pattern detection (many accounts from same source) | `users.registration_source` (new column) |
| **Trust score computation timing metadata** | Timestamp, duration, input count, and error count for each batch computation | Monitoring computation health; detecting stale scores | `trust.computation_runs` (new table: `id`, `started_at`, `completed_at`, `firms_computed`, `errors`, `algorithm_version`) |
| **Evidence perceptual hash** | Computed at upload time for all image-based evidence | Duplicate and similarity detection across submissions | `verifications.perceptual_hash` (new column, in addition to the existing `evidence_hash` which is a cryptographic hash) |
| **Firm external signals** | Weekly web scrape of Reddit/Discord/Twitter mentions per firm; Finance Magnates news | Cross-referencing internal data with external sentiment; fake firm detection | New table: `firm_external_signals` (`firm_id`, `source`, `mention_count`, `sentiment_score`, `scraped_at`) |
| **Monitoring cross-schema role** | New PostgreSQL role `monitoring_reader` with read-only access to `trust` AND `b2b` schemas | B2B payment correlation monitoring (the ONLY permitted cross-schema access) | Database role, not a table. Must be documented in the firewall specification. Access restricted to automated monthly job, not any human user. |

### 5.2 Instrumentation Requirements

| Instrumentation | Implementation | Priority |
|---|---|---|
| **Event tracking for submission funnel** | PostHog events: `submission_started`, `evidence_uploaded`, `submission_completed`, `submission_abandoned` with step timing | Day Two launch |
| **Trust score computation observability** | Structured logging for each batch computation cycle: input counts per firm, component scores, weights applied, velocity limits triggered, errors | Day One (basic), Day Two (full) |
| **Fraud check observability** | Log each automated check result per submission (metadata check: pass/fail, duplicate check: pass/fail, plausibility: pass/fail, composite fraud_score) | Day Two launch |
| **User segment classification events** | Analytics event when a user's behavioral segment changes (Evaluator → Burned Veteran → Monitor) | Day Two + 1 month |
| **API verification connection tracking** | Track API connections: connected, disconnected, data_synced, sync_failed, with per-platform metrics | Day Two launch |
| **B2B correlation monitoring job** | Scheduled monthly job that reads from both schemas (using `monitoring_reader` role), computes correlation metrics, writes results to a monitoring-specific table, and generates alert if thresholds crossed | Month 1 post Day Two |

### 5.3 Data Retention Policies

| Data Type | Retention | Rationale |
|---|---|---|
| **Trust score history** (`score_history`) | Indefinite | Core audit trail; must be reproducible for any historical period |
| **Score audit log** (`score_audit_log`) | Indefinite | Immutable audit trail; legal and compliance requirement |
| **Computation run metadata** (`computation_runs`) | 2 years | Operational monitoring; not needed beyond operational relevance |
| **Payout records** (`payouts`) | Indefinite (anonymized after 5 years) | Core data asset; scoring input. After 5 years, replace `user_id` with anonymous hash. |
| **Verification records** (`verifications`) | Indefinite | Audit trail for evidence processing decisions |
| **Evidence files** (screenshots, bank statements) | 90 days post-verification (per technical architecture) | PII minimization; the verification decision and metadata are retained, not the raw file |
| **Device fingerprint hashes** | 1 year | Sybil detection; diminishing value over time as devices change |
| **IP geolocation data** | 1 year | Geographic analysis; privacy concern with longer retention |
| **Referrer URLs** | 1 year | Brigading detection |
| **User navigation paths** (PostHog) | 90 days | Behavioral analysis; high volume, low long-term value |
| **Monitoring alert records** | 2 years | Operational forensics; audit of response to anomalies |
| **B2B correlation reports** | Indefinite | Transparency reporting; published externally |
| **External firm signals** | 2 years | Cross-referencing; historical trend analysis |

### 5.4 Dashboard Specifications

#### Dashboard 1: Verification Operations

- **Audience**: Verification ops team (manual reviewers), ops lead
- **Refresh**: Real-time (15-second auto-refresh)
- **Key Visualizations**:
  - **Queue depth gauge**: Current items in manual review queue (with 48h SLA indicator) — the primary operational metric
  - **Submission volume time series** (7-day, by tier): Area chart showing daily submissions stacked by evidence tier — detects volume anomalies
  - **Auto-approval rate trend** (30-day): Line chart — monitors automated check calibration
  - **Processing latency histogram**: Distribution of submission-to-verified times for the last 7 days — identifies bottlenecks
  - **Flagged submissions by reason**: Bar chart of why submissions were flagged (metadata fail, duplicate, plausibility, behavioral) — identifies which fraud checks fire most
  - **FNR tracking** (monthly): % of flags overturned in manual review — automated system accuracy

#### Dashboard 2: Trust Score Health

- **Audience**: Product team, ops lead, executives
- **Refresh**: After each trust score computation cycle (every 6h Day One, 1h Day Two)
- **Key Visualizations**:
  - **Score distribution histogram**: Distribution of all firm trust scores — should be roughly normal; bimodal indicates data quality issue
  - **Score stability heatmap**: Firms x Time, color-coded by score change magnitude — highlights volatile firms
  - **Component contribution breakdown**: Stacked bar per firm showing each component's contribution to overall score — identifies dominance
  - **Data confidence distribution**: Histogram of data_confidence values across all firms — tracks data accumulation progress
  - **Velocity limit activations** (per cycle): Count of firms where the 1.0-point cap was triggered — if many firms hit it, either the cap is too tight or something systemic is changing
  - **Phase distribution**: Pie chart showing % of firms in Phase A / Phase B / Phase C — tracks Day One → Day Two transition

#### Dashboard 3: Gaming & Integrity

- **Audience**: Ops lead, security team (when hired), executives
- **Refresh**: Hourly
- **Key Visualizations**:
  - **Anomaly score per firm** (top 20): Ranked bar chart of composite anomaly scores — the "hot list"
  - **Alert cascade activity**: Timeline showing LOW / MEDIUM / HIGH / CRITICAL alerts over the past 30 days — operational tempo
  - **Sybil risk indicators**: Device fingerprint cluster map showing IP/device reuse patterns — visual pattern detection
  - **B2B correlation gauge**: Single large number showing the latest correlation coefficient with traffic-light coloring (green: < 0.10, yellow: 0.10-0.15, red: > 0.15) — the existential metric
  - **Submission velocity by firm**: Sparklines for top 20 firms showing 30-day submission trends — spot brigading visually
  - **Open investigations**: Table of active anomaly investigations with status, assigned analyst, and age — operational tracking

#### Dashboard 4: Cold Start & Growth (Pre-Launch through Month 6)

- **Audience**: Founders, growth lead, product team
- **Refresh**: Daily
- **Key Visualizations**:
  - **Progress to 600**: Large counter with progress bar — the pre-launch North Star
  - **Reports by channel**: Stacked area chart (Community / Influencer / Landing page) — channel performance
  - **Firm coverage map**: Table of top 20 firms with report count and data sufficiency indicator — which firms need more data
  - **Cost per report trend**: Line chart of cumulative cost / cumulative reports — efficiency tracking
  - **Landing page conversion funnel**: Funnel chart (Visitor → Form start → Evidence upload → Submission complete) — identifies drop-off
  - **Founding Verifier activation**: Cohort chart showing recruited → first submission → 3+ submissions — community health

#### Dashboard 5: Incentive System Health

- **Audience**: Product team, incentive designer
- **Refresh**: Daily
- **Key Visualizations**:
  - **Contributor conversion funnel**: Funnel from registration → first view → first submission → Verified Contributor → paid subscriber — the core product funnel
  - **Submission rate by persona**: Time series of monthly submissions per persona segment — are the right people contributing?
  - **Verified Contributor retention curve**: Cohort-based retention of Verified Contributors (% still submitting 1+/month at month N) — contribution sustainability
  - **Evidence tier migration**: Sankey diagram showing users moving from Tier 2 to Tier 3 to Tier 4 over time — are contributors upgrading their evidence quality?
  - **Reward distribution fairness**: Distribution of Verified Contributor access usage — is a small group consuming disproportionate value?

---

## 6. Statistical Confidence Framework

### 6.1 Minimum N for Statistically Meaningful Scores

The trust score is a composite of multiple components, each with different statistical requirements. The binding constraint is Payout Reliability, which is the most important Day Two component (35% weight) and requires the most data.

| Component | Data Type | Minimum N for Meaningful Score | Rationale |
|---|---|---|---|
| **Payout Reliability** | Binomial proportion (success/fail) | 20 Tier 2+ for directional; 50 for moderate confidence; 100 for high confidence | Wilson score interval analysis (see Section 1.5). At n=20, 95% CI width is ~33 points — directionally useful but not precise. |
| **Payout Speed** | Continuous (days to payout) | 15 Tier 3+ for meaningful median; 30 for stable estimate | Continuous data needs less n than binomial for a stable central tendency estimate, but payout times have high variance (skewed right). Median with bootstrap CI requires n >= 15. |
| **Rule Clarity** | Editorial assessment (PropVerify-controlled) | N/A (not user-dependent) | Based on PropVerify's own rule analysis. Available from Day One for all listed firms. |
| **Operational Stability** | Composite of signals (firm age, platforms, etc.) | N/A (public data) | Based on publicly available firm metadata. Available from Day One. |
| **Community Rating** | Ordinal (1-5 stars) | 10 distinct reviewers | At n=10, the mean rating has a standard error of ~0.4 (assuming SD=1.2 on a 5-point scale). Sufficient for rough ordering. |
| **Support & Communication** | Ordinal ratings | 10 distinct reviewers | Same rationale as Community Rating. |

**Overall score minimum N recommendations**:

| Phase | Condition | Display | Confidence |
|---|---|---|---|
| **No Score** | < 5 Tier 2+ reports OR < 5 distinct contributors | "No verified data yet" | N/A |
| **Early Data** | 5-19 Tier 2+ reports from 5+ distinct contributors | Show raw reports only; no computed score | N/A |
| **Provisional (Day Two weights begin)** | 20-49 Tier 2+ reports from 10+ distinct contributors | Show score with "Provisional" label and wide CI (e.g., "7.2 +/- 1.5") | Low-Medium |
| **Established** | 50-99 Tier 2+ reports from 20+ distinct contributors | Show score with CI (e.g., "7.8 +/- 0.6") | Medium-High |
| **High Confidence** | 100+ Tier 2+ reports from 30+ distinct contributors, with Tier 4 comprising >= 20% | Show score without qualifier | High |

### 6.2 Communicating Score Confidence to Users

The `data_confidence` field in `trust_scores` should be computed as follows:

```
data_confidence = min(
  sample_size_factor,     # f(n): 0 at n=0, 0.5 at n=20, 0.8 at n=50, 0.95 at n=100, 1.0 at n=200
  diversity_factor,       # f(distinct_contributors): 0 at 1, 0.5 at 10, 0.8 at 20, 1.0 at 30+
  freshness_factor,       # 1.0 if median submission age < 30 days; decays to 0.5 at 90 days; 0.2 at 180 days
  tier_quality_factor     # weighted avg tier (using tier weights) normalized to [0, 1]
)
```

Using `min()` rather than average ensures the weakest dimension is the binding constraint. A firm with 200 reports all from the same contributor gets a low diversity_factor, correctly reflecting low confidence.

**User-facing display**:

| data_confidence Range | Visual Indicator | Tooltip Text |
|---|---|---|
| 0.0-0.2 | 1 of 5 bars filled (gray) | "Very limited data. Treat this score as a rough estimate." |
| 0.2-0.4 | 2 of 5 bars filled | "Limited data. Score is directional but may change significantly as more data is collected." |
| 0.4-0.6 | 3 of 5 bars filled | "Moderate data. Score is reasonably reliable for comparison purposes." |
| 0.6-0.8 | 4 of 5 bars filled | "Good data. Score is based on a meaningful sample of verified payouts." |
| 0.8-1.0 | 5 of 5 bars filled (green) | "Strong data. Score is based on extensive verified evidence from many contributors." |

### 6.3 Sample Size Requirements per Trust Score Component

| Component | Metric | Required N | Achievable By | Notes |
|---|---|---|---|---|
| **Payout Reliability** | Success rate with +/- 10% precision at 95% confidence | ~100 Tier 2+ | Month 6-9 for top 10 firms | The binding constraint. Most firms will not reach this in Year 1. |
| **Payout Speed** | Median payout time with +/- 1 day precision | ~30 Tier 3+ | Month 4-6 for top 10 firms | Tier 3+ required because self-reported timing is unreliable. |
| **Community Rating** | Mean rating with +/- 0.5 point precision on 10-point scale | ~25 distinct reviewers | Month 3-4 for top 20 firms | Easier to achieve because reviews require less effort than payout verification. |
| **Support & Communication** | Mean rating with +/- 0.5 point precision | ~25 distinct reviewers | Month 3-4 for top 20 firms | Same as Community Rating. |

### 6.4 Sensitivity Analysis: How Many Fake Submissions to Move a Score

This is the critical question for gaming resistance: at different data levels, how many coordinated fake submissions would it take to move a firm's Payout Reliability score by 1 point (on a 0-10 scale)?

**Assumptions**:
- Fake submissions are all positive (trying to inflate the score)
- Fake submissions are Tier 2 (screenshot — the easiest to fabricate), weighted at 0.5x
- Existing data is Tier 3 average (1.0x weight)
- Trimmed mean excludes top/bottom 10%
- Velocity limit caps change at 1.0 point per 7 days (so the attacker needs to sustain the campaign)

| Firm's Current Data Level | Effective Weighted N | Fake Tier 2 Submissions Needed to Move Score +1 Point | Cost to Attacker (accounts + evidence fabrication) | Detection Probability |
|---|---|---|---|---|
| **20 reports (Provisional)** | ~20 | ~8-12 Tier 2 submissions | Low (~$200-500 for fake accounts + screenshots) | Medium (small sample means each submission has high leverage; anomaly detection has less baseline data) |
| **50 reports (Established)** | ~50 | ~20-30 Tier 2 submissions | Medium (~$500-1,500) | Medium-High (submission volume spike detectable) |
| **100 reports** | ~100 | ~40-60 Tier 2 submissions | High (~$1,000-3,000) | High (sustained campaign across 60+ accounts is hard to coordinate without detection) |
| **200 reports** | ~200 | ~80-120 Tier 2 submissions | Very High (~$2,000-6,000) | Very High (120 coordinated fake accounts virtually certain to trigger multiple detection signals) |
| **500 reports (mature firm)** | ~500 | ~200-300 Tier 2 submissions | Prohibitive (~$5,000-15,000) | Near-certain detection |

**Key finding**: Firms with fewer than 50 reports are vulnerable to score manipulation at a cost that is well within a firm's marketing budget ($500-1,500). This reinforces:

1. The "Provisional" label for firms with 20-49 reports is essential — users must know the score is less reliable.
2. Anomaly detection must be MOST sensitive for firms in the Provisional range, not least.
3. The source diversity requirement (10+ distinct contributors) is the most important anti-gaming measure at low N — it directly increases the cost of the attack.
4. **Recommendation**: For firms with < 50 reports, increase the source diversity requirement to 15+ distinct contributors before computing the Payout Reliability component. This raises the cost of a successful attack from 8-12 to 15+ coordinated fake accounts.

---

## 7. Monitoring Infrastructure Requirements

### 7.1 Monitoring Stack

| Component | Recommended Tool | Rationale |
|---|---|---|
| **Metric collection and alerting** | Grafana Cloud (already in tech stack) | Native PostgreSQL integration for score metrics; alerting rules for all thresholds above |
| **Product analytics** | PostHog (already in tech stack) | Funnel analysis, cohort analysis, user segmentation for incentive metrics |
| **Anomaly detection engine** | Custom service (Python/SQL) running as a scheduled job | Gaming detection requires domain-specific logic that generic APM tools can't provide; runs after each trust score computation |
| **Dashboard hosting** | Grafana dashboards | Unified dashboard layer for all 5 dashboards above |
| **Alert routing** | PagerDuty or Grafana OnCall | Severity-based routing for the alerting cascade |
| **Investigation tracking** | Linear or GitHub Issues (tagged with `anomaly-investigation`) | Track open investigations to resolution |

### 7.2 Monitoring Cost Estimate

| Item | Monthly Cost | Notes |
|---|---|---|
| Grafana Cloud (Pro) | $50-$200 | Metrics, logs, dashboards |
| PostHog (Growth) | $0-$100 | Product analytics, 1M events/month free |
| Custom anomaly detection job | $0 | Runs on existing compute; CPU cost negligible |
| PagerDuty (Starter) | $20 | On-call alerting |
| **Total** | **$70-$320/month** | Fits within the $215-$380 launch budget |

---

## 8. Decisions and Open Questions

### Decisions Made in This Document

1. **20 Tier 2+ reports is the minimum for displaying a trust score, but it is NOT sufficient for statistical confidence.** Scores at this level MUST show a "Provisional" label and wide confidence intervals. The established threshold is 50+ reports.

2. **Effective sample size should account for evidence tier quality.** 10 API-verified reports provide more confidence than 40 screenshots. Compute `effective_n = sum(tier_weight * count_per_tier)`.

3. **B2B payment correlation monitoring requires a special cross-schema database role (`monitoring_reader`).** This is the ONLY permitted cross-schema access and must be documented as an exception to the firewall policy.

4. **Anomaly detection sensitivity should be INVERSELY proportional to data volume.** Firms with fewer reports need MORE sensitive detection, not less, because each submission has higher leverage on the score.

5. **Five internal dashboards** are specified: Verification Operations, Trust Score Health, Gaming & Integrity, Cold Start & Growth, and Incentive System Health.

### Open Questions

1. **For the Systems Architect**: The technical architecture needs 8 new data points (Section 5.1). The most architecturally significant are: (a) the `monitoring_reader` cross-schema role, which is an exception to the firewall policy and must be carefully scoped, and (b) the `firm_external_signals` table, which requires a new web scraping pipeline for Reddit/Discord/Twitter. Can these be accommodated in the current architecture without compromising the firewall integrity?

2. **For the Incentive Designer**: The sensitivity analysis (Section 6.4) shows that firms with < 50 reports are vulnerable to manipulation at costs well within a firm's marketing budget. Should we increase the source diversity requirement from 10 to 15 distinct contributors for the Provisional phase? This increases gaming resistance but also increases the time to achieve a displayable score.

3. **For the Security Specialist**: The anomaly detection framework (Section 4) relies heavily on device fingerprinting for Sybil detection. FingerprintJS provides a client-side fingerprint, but sophisticated attackers can spoof fingerprints. What is the realistic detection rate for Sybil accounts using residential proxies and fingerprint randomization tools? Should we invest in server-side behavioral fingerprinting instead of (or in addition to) client-side device fingerprinting?

---

*Phase 2 deliverable — Monitoring Specifications v1.0. Ready for review.*
