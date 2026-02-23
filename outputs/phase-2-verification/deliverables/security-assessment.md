# Security & Fraud Assessment — PropVerify

**Version**: 1.0
**Author**: Security & Fraud Specialist
**Phase**: 2 (Verification & Incentive Design)
**Date**: February 2026

---

## 1. Threat Model Summary

### System Overview and Trust Boundaries

PropVerify operates across five distinct trust boundaries. Every boundary crossing is an attack surface.

```
┌─────────────────────────────────────────────────────────────────┐
│  TRUST BOUNDARY 1: Public Internet                              │
│  ┌───────────────┐  ┌───────────────┐  ┌──────────────────┐    │
│  │ Trader Browser │  │  Firm Portal  │  │  API Consumers   │    │
│  │  (B2C Users)   │  │  (B2B Users)  │  │  (Discord bots)  │    │
│  └───────┬───────┘  └───────┬───────┘  └────────┬─────────┘    │
│          │                  │                    │               │
├──────────┼──────────────────┼────────────────────┼──────────────┤
│  TRUST BOUNDARY 2: Application Layer (CDN / WAF / Load Balancer)│
│          │                  │                    │               │
│  ┌───────▼──────────────────▼────────────────────▼──────────┐   │
│  │                   Web Application                         │   │
│  │  ┌──────────┐ ┌─────────────┐ ┌───────────────────────┐  │   │
│  │  │ Auth &   │ │ Rule Engine │ │ Verification Pipeline │  │   │
│  │  │ Identity │ │ (Public     │ │ (Trader Submissions)  │  │   │
│  │  │          │ │  Data)      │ │                       │  │   │
│  │  └──────────┘ └─────────────┘ └───────────────────────┘  │   │
│  │                                                           │   │
│  │  ┌────────────────────────────────┐                       │   │
│  │  │  ██████████████████████████    │                       │   │
│  │  │  █ TRUST BOUNDARY 3:       █   │                       │   │
│  │  │  █ B2B / Trust Score       █   │                       │   │
│  │  │  █ FIREWALL                █   │                       │   │
│  │  │  ██████████████████████████    │                       │   │
│  │  │                                │                       │   │
│  │  │  ┌──────────────┐  ┌────────┐  │                       │   │
│  │  │  │ Trust Score   │  │ B2B    │  │                       │   │
│  │  │  │ Algorithm     │  │ Billing│  │                       │   │
│  │  │  │ (Read-only    │  │ & CRM  │  │                       │   │
│  │  │  │  public data) │  │        │  │                       │   │
│  │  │  └──────────────┘  └────────┘  │                       │   │
│  │  └────────────────────────────────┘                       │   │
│  └───────────────────────────────────────────────────────────┘   │
│                                                                   │
├───────────────────────────────────────────────────────────────────┤
│  TRUST BOUNDARY 4: Data Layer                                     │
│  ┌──────────┐ ┌───────────┐ ┌──────────┐ ┌──────────────────┐   │
│  │ User DB  │ │ Firm Data │ │ Evidence │ │ Trust Score      │   │
│  │ (PII)    │ │ (Public)  │ │ Store    │ │ Computed Cache   │   │
│  └──────────┘ └───────────┘ └──────────┘ └──────────────────┘   │
│                                                                   │
├───────────────────────────────────────────────────────────────────┤
│  TRUST BOUNDARY 5: External Integrations                          │
│  ┌────────────┐ ┌───────────┐ ┌──────────┐ ┌────────────────┐   │
│  │ cTrader    │ │ MetaApi   │ │ Payment  │ │ Email/SMS      │   │
│  │ Open API   │ │ (MT4/MT5) │ │ Gateway  │ │ Providers      │   │
│  └────────────┘ └───────────┘ └──────────┘ └────────────────┘   │
└───────────────────────────────────────────────────────────────────┘
```

### STRIDE Analysis by Entry Point

#### Entry Point 1: Trader Registration & Authentication

| Threat | STRIDE | Description | L | I | Score |
|--------|--------|-------------|---|---|-------|
| Fake account creation (Sybil) | S | Attacker creates hundreds of accounts to flood the system with fake verifications or reviews | 5 | 5 | 25 |
| Credential stuffing | S | Reuse of leaked credential databases to take over trader accounts | 4 | 3 | 12 |
| Identity fraud | S | Using stolen or synthetic identities to create "verified" trader accounts | 4 | 4 | 16 |
| Session hijacking | S | Stealing session tokens via XSS or network interception | 3 | 3 | 9 |
| Account takeover via password reset | S/E | Exploiting weak reset flows, especially for emerging market users with shared phones | 3 | 4 | 12 |

#### Entry Point 2: Evidence Submission Pipeline (Day Two)

| Threat | STRIDE | Description | L | I | Score |
|--------|--------|-------------|---|---|-------|
| Fabricated payout screenshots | T | Submitting doctored images as payout proof | 5 | 5 | 25 |
| Deepfake evidence | T | AI-generated bank transfer screenshots or platform interface screenshots | 4 | 5 | 20 |
| Metadata stripping/spoofing | T | Altering EXIF data, timestamps, or other metadata on submitted images | 4 | 3 | 12 |
| Replay attacks | T | Resubmitting the same legitimate evidence across multiple accounts | 3 | 3 | 9 |
| Evidence tampering in transit | T | Man-in-the-middle alteration of evidence between user and server | 2 | 4 | 8 |

#### Entry Point 3: Firm Profile & Rule Data

| Threat | STRIDE | Description | L | I | Score |
|--------|--------|-------------|---|---|-------|
| Rule data poisoning | T | Injecting incorrect rule data to make a firm appear better/worse than reality | 3 | 4 | 12 |
| Data scraping by competitors | I | Automated extraction of PropVerify's normalized rule database | 4 | 3 | 12 |
| SEO poisoning | T | Creating fake content that redirects to malicious PropVerify lookalikes | 3 | 3 | 9 |

#### Entry Point 4: Review & Rating System

| Threat | STRIDE | Description | L | I | Score |
|--------|--------|-------------|---|---|-------|
| Coordinated review bombing | T | Firm orchestrates mass negative reviews against competitors or mass positive reviews for itself | 5 | 5 | 25 |
| Incentivized reviews | T | Firms paying traders to submit positive verifications | 4 | 4 | 16 |
| Astroturfing | S/T | Creating fake "trader" personas to generate artificial trust signals | 4 | 4 | 16 |

#### Entry Point 5: Trust Score Algorithm

| Threat | STRIDE | Description | L | I | Score |
|--------|--------|-------------|---|---|-------|
| Algorithm reverse-engineering | I | Firms deduce the scoring formula to game it | 4 | 4 | 16 |
| Input manipulation | T | Targeting specific inputs the algorithm weights heavily | 4 | 4 | 16 |
| Score computation tampering | T/E | Insider or infrastructure compromise altering computed scores | 2 | 5 | 10 |

#### Entry Point 6: B2B Portal

| Threat | STRIDE | Description | L | I | Score |
|--------|--------|-------------|---|---|-------|
| B2B payment ↔ trust score leakage | E | Paid firm gains implicit or explicit score advantage | 3 | 5 | 15 |
| Unauthorized firm data access | I | One firm accessing another firm's analytics data | 3 | 3 | 9 |
| Firm impersonation | S | Attacker claims to represent a prop firm to access B2B features | 3 | 3 | 9 |

#### Entry Point 7: External APIs (Day Two)

| Threat | STRIDE | Description | L | I | Score |
|--------|--------|-------------|---|---|-------|
| API key compromise | I/E | Stolen API credentials for cTrader/MetaApi/payment gateways | 3 | 4 | 12 |
| Supply chain attack on dependencies | T/E | Compromise of a third-party SDK or API provider | 2 | 5 | 10 |
| Data injection via external API | T | Manipulated data from compromised or spoofed API endpoints | 2 | 4 | 8 |

#### Entry Point 8: Platform Availability

| Threat | STRIDE | Description | L | I | Score |
|--------|--------|-------------|---|---|-------|
| DDoS by hostile firm | D | Firm launches denial-of-service attack after negative rating | 4 | 3 | 12 |
| Content takedown abuse | D | Frivolous DMCA/legal claims to force content removal from hosting provider | 3 | 4 | 12 |
| DNS hijacking | S/D | Redirecting propverify.com to a malicious clone | 2 | 5 | 10 |

---

## 2. Top 10 Threats Ranked by Risk Score

| Rank | Threat | Category | L | I | Score | Mitigation |
|------|--------|----------|---|---|-------|------------|
| 1 | **Sybil attacks — mass fake account creation** | Spoofing | 5 | 5 | 25 | Progressive identity verification (email → phone → document); behavioral anomaly detection; device fingerprinting; rate limiting on account creation per IP/device; require minimum account age before evidence submission |
| 2 | **Fabricated payout screenshots** | Tampering | 5 | 5 | 25 | Multi-signal verification (metadata analysis, visual consistency checks, cross-reference with known templates); community flagging; prioritize API-based verification over screenshots; mark screenshot-only evidence with lower confidence tier |
| 3 | **Coordinated review bombing / manipulation** | Tampering | 5 | 5 | 25 | Temporal anomaly detection (spike analysis); reviewer reputation weighting; require verified trader identity for review eligibility; limit review velocity per account; cross-reference reviewer trading evidence |
| 4 | **Deepfake evidence submission** | Tampering | 4 | 5 | 20 | AI-based image forensics (GAN detection, noise pattern analysis, error-level analysis); compare submissions against known platform UI screenshots for pixel-level inconsistencies; require multiple corroborating evidence types; flag confidence level per evidence type |
| 5 | **Identity fraud / synthetic identities** | Spoofing | 4 | 4 | 16 | Tiered identity verification with increasing scrutiny at each trust level; cross-reference identity signals (email age, phone carrier, device history); accept emerging market ID formats; avoid requiring Western-centric documents |
| 6 | **Algorithm reverse-engineering and input manipulation** | Information Disclosure / Tampering | 4 | 4 | 16 | Publish methodology principles but not exact weights; use ensemble of signals (harder to game all simultaneously); introduce randomized audit checks; monitor for coordinated input patterns; version and rotate algorithm periodically |
| 7 | **Incentivized / paid fake verifications** | Tampering | 4 | 4 | 16 | Detect cluster patterns (multiple submissions from similar IPs/devices; burst timing); require verified identity before submission; cross-reference against known trader behavior; community whistleblower mechanism with anonymous reporting |
| 8 | **B2B payment ↔ trust score firewall breach** | Elevation of Privilege | 3 | 5 | 15 | Architectural separation (separate databases, services, and access controls for scoring vs. billing); automated audit trail logging all score computations; public transparency report showing no correlation between payment status and scores; code review policy requiring dual approval for any change touching score logic |
| 9 | **Legal/content takedown attacks** | Denial of Service | 3 | 4 | 12 | Pre-establish relationship with hosting provider's abuse team; maintain factual, evidence-based content (reduce defamation exposure); legal defense fund; jurisdiction selection (incorporate in press-freedom-friendly jurisdiction); maintain mirrors and backup hosting |
| 10 | **DDoS by hostile firm** | Denial of Service | 4 | 3 | 12 | CDN with built-in DDoS protection (Cloudflare, AWS Shield); rate limiting; geographic distribution; incident response playbook; maintain static cached version of site for degraded mode |

---

## 3. Fraud Scenarios

### Scenario 1: Firm-Orchestrated Sybil Attack ("Verification Factory")

- **Description**: A prop firm with a poor payout record creates dozens or hundreds of fake trader accounts, each submitting fabricated payout evidence to inflate the firm's verification count and trust score. The firm may use a team of employees or contracted freelancers in different countries to create the appearance of geographic diversity.

- **Attack Vector**:
  1. Firm creates 50-200 email accounts using unique domains or disposable email services
  2. Registers trader accounts with varying profiles (different names, countries, trading styles)
  3. Each account submits fabricated or semi-legitimate payout evidence (altered screenshots, reused bank receipts with modified details)
  4. Accounts drip-feed submissions over weeks to avoid temporal spikes
  5. Some accounts also submit positive reviews to reinforce the verification data

- **Detection Signals**:
  - Device fingerprint clustering (multiple accounts from same device/browser)
  - IP subnet clustering (accounts created from same organizational IP range)
  - Evidence metadata similarity (screenshots with identical resolution, crop patterns, timestamp formats)
  - Behavioral homogeneity (similar submission timing, similar account creation patterns)
  - Unrealistic payout-to-challenge ratios for a specific firm vs. industry benchmarks
  - Sudden improvement in a firm's metrics without corresponding community discussion

- **Prevention Controls**:
  - Progressive identity verification: email → phone verification → government ID (required before evidence counts toward trust scores)
  - Device fingerprinting via client-side signals (canvas fingerprint, WebGL, timezone, installed fonts)
  - Minimum account age (30+ days) and activity requirement before evidence submission
  - Rate limiting: no more than one payout verification per account per firm per 14-day period
  - Cross-reference submitted payout amounts against known firm payout distributions

- **Response Procedure**:
  1. Quarantine all suspected Sybil accounts (evidence hidden from public, not deleted)
  2. Recalculate firm's trust score excluding quarantined submissions
  3. Flag firm profile with "Anomalous activity detected — under review"
  4. Notify the firm and request explanation
  5. If confirmed, permanently mark the firm's profile with "Coordinated manipulation attempt detected" and publish a transparency report
  6. Report to relevant authorities if evidence of wider fraud

- **Residual Risk**: Sophisticated actors using residential proxies, real devices, and real stolen identities can evade device fingerprinting and IP clustering. Detection relies on behavioral patterns, which can be defeated by patient, well-resourced attackers who submit slowly over months. Accepted because: (a) the cost of attack scales with the number of convincing fake accounts, (b) cross-referencing multiple signals raises the bar significantly, and (c) API-based verification (Day Two) makes screenshot-based fraud obsolete for cooperating firms.

---

### Scenario 2: Screenshot Fabrication with AI/Deepfake Tools

- **Description**: A trader or firm uses AI image generation tools, Photoshop, or browser developer tools to create realistic-looking payout confirmation screenshots from prop firm dashboards or bank interfaces. With modern generative AI, creating a convincing screenshot is trivially easy.

- **Attack Vector**:
  1. Attacker captures a real prop firm dashboard or bank transfer page
  2. Modifies key fields (payout amount, date, account number) using image editing or browser DevTools
  3. Generates a clean screenshot from the modified page
  4. Submits as evidence with matching narrative ("received my $5,000 payout from Firm X on Jan 15")
  5. Alternatively, uses AI image generation tools to create entirely synthetic screenshots

- **Detection Signals**:
  - Error Level Analysis (ELA) detects regions with different compression levels (indicating editing)
  - Font rendering inconsistencies (synthetic text often has slightly different antialiasing)
  - Pixel-level comparison against known legitimate screenshots from the same platform
  - Metadata inconsistencies (claimed to be a phone screenshot but EXIF shows desktop resolution)
  - Evidence that doesn't match known UI patterns for the claimed firm/platform version
  - Submission pattern anomalies (account only submits for firms with poor ratings)

- **Prevention Controls**:
  - **Tier the evidence**: Screenshots alone are "Community-Reported" (lowest trust tier). API-verified data is "PropVerify Verified" (highest tier). Make the tier system visible to users so they can calibrate their own trust.
  - Require multiple corroborating evidence types for higher-tier verification (screenshot + bank statement + trading journal entry)
  - Implement automated image forensics pipeline (ELA, GAN detection, noise analysis)
  - Template matching: maintain a library of known legitimate UI layouts per firm; flag deviations
  - Require video screen recording (harder to fake than static screenshots) for high-value verifications

- **Response Procedure**:
  1. Automatically flag suspicious submissions for manual review
  2. Do not count flagged submissions toward trust scores until reviewed
  3. If confirmed fake: ban account, record the fraud pattern for future detection, reduce trust score for any other submissions from this account
  4. Publish anonymized statistics on fraud detection rates to deter future attempts

- **Residual Risk**: AI-generated images are improving faster than detection tools. Within 12-18 months, it will be effectively impossible to reliably distinguish AI-generated screenshots from real ones using image forensics alone. This is why screenshot-based verification must be treated as a LOW-CONFIDENCE signal and the roadmap must prioritize API-based verification. Accepted because: at launch, screenshots with community cross-validation are better than nothing, and the tiered confidence system manages user expectations.

---

### Scenario 3: Firm-Funded "Reputation Laundering" Campaign

- **Description**: A firm with deteriorating payout performance pays traders, influencers, or marketing agencies to submit genuine-looking positive data to PropVerify, drowning out legitimate negative signals. Unlike Scenario 1, these may be real people with real trading accounts — they're just being compensated to present a misleadingly positive picture.

- **Attack Vector**:
  1. Firm identifies traders who have received genuine payouts (even small ones)
  2. Offers them $50-$200 to submit verification evidence and a positive review on PropVerify
  3. Traders submit real evidence of real (possibly cherry-picked) payouts
  4. The campaign generates a wave of genuine-looking positive signals
  5. Simultaneously, the firm's affiliate network publishes content linking to the PropVerify profile to boost its visibility

- **Detection Signals**:
  - Sudden spike in positive submissions for a specific firm (temporal anomaly)
  - Submissions clustered around small/minimum payout amounts (firm selectively fast-tracking small payouts to generate positive evidence while delaying larger ones)
  - Reviewer accounts that are active only for one firm (single-purpose accounts)
  - Correlation between firm marketing campaigns and submission spikes
  - Community reports or whistleblower tips

- **Prevention Controls**:
  - Weight long-term behavioral patterns over recent activity (algorithmic dampening of sudden positive spikes)
  - Track and display the distribution of payout amounts (a firm that only has verified $100 payouts but claims $10K+ capability is suspicious)
  - Require reviewer accounts to have activity across multiple firms (reduces single-purpose sock puppet value)
  - Display submission velocity charts publicly on firm profiles (so users can see suspicious spikes themselves)
  - Community whistleblower channel with anonymous reporting

- **Response Procedure**:
  1. When a spike is detected, apply algorithmic dampening (reduce the weight of clustered submissions)
  2. Flag the firm profile with "Unusual submission activity — analysis in progress"
  3. Investigate the source of the spike
  4. If incentivized submissions are confirmed, mark all identified paid submissions and adjust trust score
  5. Publish transparency report

- **Residual Risk**: If a firm pays real traders to submit real evidence of real payouts, the evidence itself is genuine. Detection depends on pattern analysis, not evidence authentication. A patient firm that spreads payments over months across diverse traders would be very difficult to detect. Accepted because: (a) the cost to the firm scales linearly with the number of paid submissions, (b) algorithmic dampening reduces the impact even if individual submissions aren't caught, and (c) this is a problem every review platform faces (Yelp, TripAdvisor, Amazon) and no solution is perfect.

---

### Scenario 4: Reverse-Engineering and Gaming the Trust Score Algorithm

- **Description**: A technically sophisticated firm or its consultants reverse-engineer PropVerify's scoring algorithm by systematically testing different inputs and observing score changes. Once the algorithm's weights are understood, they optimize their operations (or their submitted data) to maximize their score without genuinely improving their service.

- **Attack Vector**:
  1. Create multiple test accounts to submit controlled variations of data
  2. Submit verifications with systematically varied attributes (different payout amounts, timing, reviewer profiles)
  3. Observe score changes after each submission to infer variable weights
  4. Build a model of the scoring algorithm
  5. Optimize firm operations or data submissions to maximize score (e.g., fast-track small payouts if payout speed is heavily weighted, while delaying large ones)

- **Prevention Controls**:
  - **Publish the principles, not the weights**: Disclose that the algorithm considers payout speed, consistency, volume, community sentiment, and rule transparency — but do not disclose exact weights or the mathematical model
  - Use an **ensemble of signals** that makes gaming all dimensions simultaneously prohibitively expensive (a firm optimizing for speed at the expense of large payout reliability would lose on the volume dimension)
  - **Introduce non-deterministic elements**: Randomized audit weights, periodic recalibration, seasonal adjustments
  - **Monitor for systematic probing**: Detect accounts that submit data with controlled variations (statistical pattern detection)
  - **Version and rotate**: Periodically update algorithm weights and methodology (with public changelog); make old gaming strategies obsolete

- **Response Procedure**:
  1. If probing behavior is detected, rate-limit the suspected accounts
  2. Conduct ad-hoc algorithm audit to assess whether the scoring is producing distorted results
  3. If gaming is confirmed, adjust algorithm weights, recalculate affected scores, and publish a transparency note

- **Residual Risk**: Any scoring system can be partially gamed if participants can observe its outputs. This is fundamental. The mitigation is to make the cost of gaming exceed the benefit, not to make gaming impossible. Accepted because: (a) multi-dimensional scoring is expensive to game across all dimensions, (b) periodic rotation forces attackers to continuously re-invest, and (c) transparency of methodology (publishing principles) builds user trust even if it gives firms some insight.

---

### Scenario 5: Legal/Physical Intimidation Campaign

- **Description**: A firm with a low PropVerify rating uses legal threats, domain complaints, or physical intimidation to force PropVerify to remove or alter negative information. This is not theoretical — prop firm owners have sent legal threats to individual bloggers and YouTubers for negative reviews. A well-funded firm with operations in jurisdictions with weak press protections could escalate significantly.

- **Attack Vector**:
  1. **Phase 1 — Legal pressure**: Firm sends cease-and-desist letter claiming defamation, threatening lawsuits in plaintiff-friendly jurisdictions (e.g., UK libel law, UAE cyber defamation law)
  2. **Phase 2 — Platform pressure**: Files DMCA takedown notices with hosting provider claiming PropVerify's firm profile uses copyrighted content (firm logos, screenshots)
  3. **Phase 3 — Regulatory complaint**: Files complaints with financial regulators claiming PropVerify is operating as an unregistered financial advisor or rating agency
  4. **Phase 4 — Personal targeting**: Identifies PropVerify team members and sends threats directly; doxes founders on social media
  5. **Phase 5 — Coordinated discrediting**: Funds social media campaigns questioning PropVerify's integrity; pays influencers to publish "exposé" content

- **Detection Signals**:
  - Receipt of legal threats (obvious)
  - Hosting provider notifications
  - Social media mention spikes with negative sentiment tied to a specific firm
  - Coordinated negative reviews of PropVerify on Trustpilot or app stores

- **Prevention Controls**:
  - **Incorporate in a press-freedom-friendly jurisdiction** (US, UK, Netherlands, or Estonia) with strong Section 230 or equivalent protections
  - **Retain libel/defamation counsel pre-launch** — do not wait for the first threat
  - **All content must be factual and evidence-based**: No opinions, no editorial ratings, no characterizations of firms as "scams." Present data: "Firm X has N verified payouts, average payout time is Y days, Z% of submissions report issues." Let users draw their own conclusions.
  - **Implement "fair comment" protections**: Clearly label community reviews as user opinions, not PropVerify's position
  - **DMCA defense**: Register a DMCA agent; prepare counter-notifications; fair use analysis for firm logos/screenshots
  - **Founder personal security**: Use corporate registration (not personal names) for domain and hosting; use a PO Box for business address; limit personal information on company website
  - **Budget for legal defense**: Allocate 5-10% of initial funding to a legal defense reserve
  - **Mirror critical data**: Maintain backup hosting and data mirrors so a takedown of one server doesn't destroy the platform

- **Response Procedure**:
  1. Any legal threat goes to retained counsel immediately — founders do not respond directly
  2. Document the threat (screenshot, timestamp, sender)
  3. Assess the credibility and jurisdiction of the threat
  4. If the threat has legal merit (actual factual error), correct the specific error and document the correction publicly
  5. If the threat is baseless (intimidation), send a standard response via counsel and continue operations
  6. If personal threats are received, involve law enforcement
  7. Consider publishing a transparency report about legal threats received (redacted appropriately) — this builds community trust

- **Residual Risk**: A well-funded hostile firm in a jurisdiction without strong press protections could impose significant legal costs even with meritless claims. PropVerify's team (a pre-revenue startup) may not have the resources for sustained legal battles. This is the most dangerous non-technical threat and requires early allocation of a legal defense budget. Accepted because: the alternative is self-censorship, which destroys the core value proposition. The mitigation is to be factual, well-documented, and legally prepared.

---

### Scenario 6: Insider Threat — B2B Revenue Corrupting Trust Scores

- **Description**: An internal PropVerify employee, under pressure to close B2B deals, subtly adjusts scoring methodology, data weights, or data presentation in ways that benefit paying firms. This could happen without any overt corruption — a product manager might argue "let's give verified firms more visibility" (which happens to correlate with paying firms because paying firms are more likely to seek verification).

- **Attack Vector**:
  1. A sales team member tells a potential B2B client "your score could improve if you sign up for our verification process"
  2. A product decision to "boost visibility for verified firms" is implemented, and verified firms happen to be paying firms
  3. An engineer with access to both the scoring and billing databases runs a query that correlates the two
  4. Over time, subtle biases accumulate without any single corrupt decision

- **Detection Signals**:
  - Statistical correlation between B2B payment status and trust score changes (automated monitoring)
  - Customer support tickets suggesting sales team implied score benefits from purchasing
  - Code commits that modify scoring logic without proper review
  - Data access logs showing queries that join scoring and billing data

- **Prevention Controls**:
  - **Architectural separation** (see Section 7 — B2B Firewall Audit)
  - **Automated correlation monitoring**: Run monthly statistical tests for correlation between payment status and score changes
  - **Code review policy**: Any change to scoring logic requires review by two engineers, neither of whom has any sales/BD responsibilities
  - **Access control**: Scoring data and billing data have separate access control lists; no single role has write access to both
  - **Sales script compliance**: Written policy that sales team may never imply or state that purchasing affects scores; record and audit sales calls
  - **Public transparency report**: Quarterly publication of aggregate statistics showing no correlation between payment and scores

- **Response Procedure**:
  1. If correlation is detected, freeze scoring updates and investigate
  2. If intentional manipulation: terminate responsible employee, recalculate all affected scores, publish a full transparency report
  3. If unintentional bias: fix the root cause (adjust algorithm, change product feature), publish explanation
  4. In either case, submit to an external audit of the scoring system

- **Residual Risk**: Subtle institutional bias is the hardest threat to detect because it doesn't require overt corruption. The Yelp analogy is direct — Yelp denies any correlation between advertising and reviews, but the perception persists and has damaged their credibility permanently. PropVerify must be more transparent than Yelp from day one. Accepted because: the risk is structural and cannot be fully eliminated; mitigation is transparency, architectural separation, and monitoring.

---

### Scenario 7: Emerging Market Identity Fraud

- **Description**: Users in emerging markets (Nigeria, India, Southeast Asia) use synthetic or borrowed identities to create multiple accounts, either for personal benefit (multiple verifications from one person) or as part of a fraud-as-a-service operation selling "verified PropVerify accounts."

- **Attack Vector**:
  1. Attacker acquires stolen or synthetic identity documents (widespread availability in some markets for $5-$20)
  2. Creates multiple PropVerify accounts, each with different identity documents
  3. Builds credibility on each account over time
  4. Sells "verified accounts" to firms seeking to submit fake reviews, or uses them for personal Sybil attacks
  5. Alternatively, a fraud ring operates a "verification factory" using pooled stolen identities

- **Detection Signals**:
  - Device/browser fingerprint reuse across multiple accounts
  - Identity documents from known fraud sources or with known fabrication patterns
  - Account behavioral similarity (login times, interaction patterns, submission styles)
  - Unusual geographic distribution of "verified" traders for a specific firm
  - Fraud marketplace monitoring (dark web / Telegram channels selling PropVerify accounts)

- **Prevention Controls**:
  - Accept diverse identity documents (not just Western government IDs): national IDs, voter cards, utility bills, mobile money account verification
  - Use document verification services that cover emerging market ID formats (Smile Identity for Africa, Digilocker for India)
  - Implement liveness detection for document verification (selfie matching against ID photo)
  - Progressive verification tiers (see Section 6 — Identity Verification Assessment)
  - Monitor for document reuse (hash-matching submitted documents against previously submitted ones)

- **Response Procedure**:
  1. Quarantine suspected synthetic identity accounts
  2. Request additional verification from flagged users (video call, additional documents)
  3. If fraud is confirmed, ban all linked accounts and record device/document fingerprints
  4. Report to identity fraud databases

- **Residual Risk**: Identity verification in emerging markets is fundamentally harder than in Western markets. Government ID databases are incomplete, document standards vary, and many legitimate users lack traditional identity documents. PropVerify must balance fraud prevention with accessibility — excessive friction will drive away the most important user segment. Accepted because: a tiered system that starts with low-friction verification and escalates only when risk signals appear is the best trade-off.

---

## 4. Security Architecture Recommendations

### Layer-by-Layer Controls

| Layer | Recommendation | Priority | Rationale |
|-------|---------------|----------|-----------|
| **Network** | CDN with DDoS protection (Cloudflare Pro or AWS CloudFront + Shield); WAF with OWASP rule set; rate limiting per IP and per account | **Launch** | A hostile firm DDoSing the site after a bad rating is a near-certainty. Cost: ~$200-500/month. |
| **Network** | DNS security (DNSSEC, registrar lock, multi-factor on DNS management) | **Launch** | DNS hijack redirecting users to a phishing clone is high-impact and preventable. Cost: free-$20/month. |
| **Application — Auth** | Email + password with bcrypt; mandatory email verification; optional TOTP 2FA; OAuth social login (Google, Apple) | **Launch** | Standard auth stack. No SMS-based 2FA at launch (SIM swap attacks are common in target markets). |
| **Application — Auth** | Progressive identity verification (see Section 6) | **Launch (Tier 1-2), 6 months (Tier 3)** | Required to prevent Sybil attacks. Tier 1-2 are low-friction; Tier 3 (document verification) is expensive and complex. |
| **Application — Evidence** | Image upload pipeline with metadata extraction, ELA analysis, format validation, virus scanning | **Day Two launch** | Only needed when evidence submission goes live. |
| **Application — Evidence** | Evidence confidence tiering system (Community-Reported → Cross-Verified → API-Verified) | **Day Two launch** | Critical framing that sets user expectations about evidence reliability. |
| **Application — Scoring** | Scoring service as isolated microservice with read-only access to public data; no access to billing data; separate deployment pipeline | **Launch (architectural decision), Day Two (implementation)** | The B2B firewall is existential. The architecture must enforce it from day one, even if the full scoring algorithm comes later. |
| **Application — API** | API authentication with short-lived tokens; rate limiting; input validation; output filtering | **Day Two (when external APIs go live)** | Standard API security. |
| **Data** | Encryption at rest (AES-256) for PII and evidence storage; TLS 1.3 for all transit; database access via connection pooling with separate credentials per service | **Launch** | Baseline data protection. Regulatory requirement in many jurisdictions. |
| **Data** | Separate databases for user PII, firm public data, evidence, and billing; no cross-database joins in application code | **Launch (schema design)** | Enforces trust boundaries at the data layer. Prevents accidental data leakage between domains. |
| **Data** | Immutable audit log for all trust score computations and all evidence submissions | **Launch** | Essential for transparency reports and forensic investigation. Use append-only storage (e.g., AWS QLDB or append-only S3 bucket). |
| **Operational** | Automated vulnerability scanning (Dependabot, Snyk) on every PR; SAST in CI pipeline | **Launch** | Catch known vulnerabilities before deployment. Free or low-cost. |
| **Operational** | Incident response playbook covering: data breach, DDoS, legal threat, fake evidence discovery, insider threat | **Launch** | Document-only at launch. No dedicated security team needed yet, but the team must know what to do. |
| **Operational** | Logging and monitoring: centralized logs (CloudWatch/Datadog), alerting on auth failures, evidence submission anomalies, score computation errors | **Launch** | Can't detect threats without visibility. |
| **Organizational** | Background checks for all employees with access to scoring or user data | **Launch** | Insider threat mitigation. Low cost, high value. |
| **Organizational** | Security awareness training for all team members (phishing, social engineering, handling legal threats) | **Launch** | Cost: ~$500. Value: prevents the team from being the weakest link. |

---

## 5. Phased Security Roadmap

### Phase A: Pre-Launch / Day One (Rule Comparison Engine)

**Security posture**: Adequate for a public information tool with user accounts.

| Control | Why Now | Effort |
|---------|---------|--------|
| CDN + WAF + DDoS protection | Hostile firms will attempt disruption early | 1-2 days config |
| Standard auth (email/password, bcrypt, email verification, TOTP option) | Baseline account security | Built into auth library |
| HTTPS everywhere (TLS 1.3, HSTS) | Baseline transport security | 1 hour config |
| DNS security (DNSSEC, registrar lock) | Prevent DNS-based impersonation | 1 hour config |
| Encryption at rest for user database | Regulatory baseline | Database config flag |
| Rate limiting (account creation, login, API) | Prevent automated abuse | 1-2 days |
| Automated dependency scanning (Dependabot/Snyk) | Catch known vulns | 30 min setup |
| Centralized logging and basic alerting | Visibility into attacks | 1-2 days |
| Incident response playbook (document, no tooling) | Know what to do when attacked | 1 day to write |
| Legal counsel retainer (libel/defamation) | First legal threat may come before Day Two | Business decision |
| Immutable audit log for rule data changes | Transparency and forensics | 1 day |
| Separate database schemas for user PII vs. public firm data | Enforce trust boundaries early | Architecture decision |

**What is NOT needed at Day One**:
- Identity document verification (no evidence submission yet)
- Image forensics pipeline (no screenshots being submitted)
- Full trust score algorithm security (scoring is basic at launch)
- Dedicated security team
- Penetration testing (do this before Day Two launch)

**Estimated cost**: $200-800/month (CDN, monitoring); $2,000-5,000 legal retainer; ~10 engineering days total.

---

### Phase B: Day Two Launch (Evidence Submission + Trust Scores)

**Security posture**: Must handle adversarial user-submitted content and protect the scoring algorithm.

| Control | Why Now | Effort |
|---------|---------|--------|
| Progressive identity verification (Tier 1-2) | Evidence submission requires verified identities | 1-2 weeks integration |
| Image upload pipeline (metadata extraction, ELA, virus scanning) | Submitted evidence is adversarial input | 1-2 weeks |
| Evidence confidence tiering (Community-Reported / Cross-Verified / API-Verified) | Set user expectations; reduce reliance on screenshots | 1 week |
| Scoring microservice isolation (separate service, deployment, credentials) | B2B firewall enforcement | 1-2 weeks |
| Behavioral anomaly detection v1 (temporal spikes, device clustering) | Detect Sybil attacks and coordinated manipulation | 2-3 weeks |
| Penetration test (external) | Validate security posture before adversarial content goes live | 1 week, $5K-$15K |
| Device fingerprinting (client-side) | Sybil detection input | 1 week |
| Community flagging/whistleblower mechanism | Leverage community for fraud detection | 1 week |
| Automated B2B/scoring correlation monitoring | Detect firewall breaches | 1 week |
| Review velocity limiting and reviewer reputation system | Prevent review bombing | 1-2 weeks |

**Estimated cost**: $500-1,500/month (identity verification API, monitoring); $5K-$15K (pen test); ~8-12 engineering weeks total.

---

### Phase C: Growth Phase (6-12 Months Post Day Two)

**Security posture**: Scaled fraud detection, API security, and compliance alignment.

| Control | Why Now | Effort |
|---------|---------|--------|
| Tier 3 identity verification (document verification with liveness) | Needed for highest trust tier; required for regulatory compliance in some markets | 2-3 weeks + vendor integration |
| API-based verification pipeline (cTrader, MetaApi) | Replace screenshot reliance with API data | 2-4 weeks per platform |
| ML-based fraud detection (behavioral clustering, anomaly scoring) | Rule-based detection reaches limits at scale | 4-6 weeks |
| SOC 2 Type I preparation | B2B customers will request it; investor due diligence | 3-6 months, $20K-$50K |
| Bug bounty program (HackerOne or Bugcrowd) | Crowdsourced vulnerability discovery | $5K-$20K/year |
| Red team exercise (annual) | Simulate realistic attacks | $10K-$30K |
| Quarterly transparency report | Public accountability for scoring independence | Ongoing |

---

### Phase D: Maturity (12+ Months Post Day Two)

| Control | Why Now | Effort |
|---------|---------|--------|
| SOC 2 Type II certification | Required for enterprise B2B contracts | 6-12 months |
| GDPR/privacy compliance formalization | Required as user base scales in EU | 2-3 months |
| External scoring algorithm audit (annual) | Build trust; pre-empt regulatory requirements | $15K-$40K/year |
| Dedicated security hire | Security program needs full-time ownership | $120K-$180K/year |
| Incident response retainer (IR firm) | Professional response capability for major incidents | $30K-$60K/year |

---

## 6. Identity Verification Assessment

### The Core Tension

PropVerify needs verified identities to prevent Sybil attacks and ensure evidence credibility. But excessive identity verification friction will drive away the most important user segment — emerging market traders who may lack Western-standard identity documents, distrust platforms asking for personal information, and are accessing via mobile with limited bandwidth.

### Recommended Tiered Approach

| Tier | Name | Requirements | What It Unlocks | Friction Level |
|------|------|-------------|-----------------|---------------|
| 0 | **Anonymous** | Email only | Browse firm comparisons; view trust scores; read reviews | None |
| 1 | **Registered** | Email + phone verification | Write reviews (weighted low in algorithm); follow firms; receive alerts | Very Low |
| 2 | **Verified Trader** | Tier 1 + trading account proof (screenshot of active account dashboard, or API connection) | Submit payout evidence (Community-Reported tier); reviews weighted higher; access to community features | Low-Medium |
| 3 | **Identity Verified** | Tier 2 + government ID + liveness check | Submit payout evidence (Cross-Verified tier); reviews weighted highest; eligible for community moderator roles; data contributes to trust scores with full weight | Medium-High |

### Emerging Market Considerations

| Challenge | Mitigation |
|-----------|-----------|
| Many Nigerian users lack government ID | Accept National Identification Number (NIN), voter's card, driver's license; partner with Smile Identity which supports 50+ African ID types |
| Indian users have Aadhaar but privacy concerns | Use Digilocker for consent-based verification; accept PAN card, voter ID as alternatives |
| Users distrust platforms asking for ID | Clearly explain why verification is needed ("to prevent fake reviews from harming real traders"); allow users to verify through a trusted third-party service rather than uploading directly to PropVerify; publish data retention policy (IDs are verified and deleted, not stored) |
| Limited bandwidth for document upload | Optimize for mobile: compressed image upload, progressive loading, offline capability for image capture with delayed upload |
| Shared devices | Device fingerprinting must account for shared devices; don't flag shared device access as automatically suspicious in regions where this is common |
| Phone verification costs | Use a provider with good emerging market coverage and pricing (Africa's Talking, Twilio with local number support); consider WhatsApp-based verification as an alternative |

### What NOT to Do

- **Do not require government ID for basic functionality.** This will kill adoption in emerging markets. The tiered system ensures that identity-verified users have the most influence, but unverified users can still access the core product.
- **Do not store identity documents permanently.** Verify, extract the necessary signals (name match, liveness check, document validity), store the verification result, and delete the document. This reduces breach impact and simplifies data protection compliance.
- **Do not use SMS-based 2FA as the primary second factor.** SIM swap attacks are rampant in Nigeria and India. Use TOTP (Google Authenticator) or email-based verification as the primary second factor; SMS only as a backup.

---

## 7. B2B Firewall Security Audit

### The Proposed Architecture

Phase 1 established that PropVerify's trust scores must be "algorithmically independent" of B2B payment status. The Product Lead proposed this as a "hard technical constraint enforced in the codebase, not a policy guideline." This section assesses whether that's technically achievable and what could breach it.

### Architectural Requirements for a Sound Firewall

For the B2B/trust score separation to be technically sound, the following must hold:

1. **Data isolation**: The trust score computation service must have zero access to billing/payment/CRM data. Not "no current access" — zero technical capability to access it. This means separate databases, separate service accounts, and no shared data stores.

2. **Code isolation**: The scoring service must be a separate deployable artifact (microservice or at minimum a separate module with enforced interface boundaries). No developer should be able to accidentally introduce a dependency on billing data.

3. **Deployment isolation**: Scoring service deployments should require review by a dedicated team (or at minimum, a named set of reviewers who have no sales/BD responsibilities).

4. **Access control isolation**: Database credentials for the scoring service should not permit access to billing tables. Even at the infrastructure level (e.g., AWS IAM), the scoring service's execution role should have no permission to access billing resources.

5. **Audit completeness**: Every trust score computation must be logged with its inputs, so any future audit can reproduce the score and verify that no billing data was used.

### Breach Vectors (How the Firewall Could Fail)

| Vector | Description | Severity | Mitigation |
|--------|-------------|----------|-----------|
| **Shared database** | If scoring and billing data live in the same database instance, a single query or ORM misconfiguration could join them | High | Physically separate databases with separate credentials. No exceptions. |
| **Feature flag correlation** | A feature flag like "show_enhanced_listing" correlates perfectly with "is_paying_customer." If the scoring algorithm can see any feature flags, it can infer payment status. | High | Scoring service has no access to feature flag system. All data the scoring service sees must be stripped of any B2B-derived signals. |
| **Shared user/firm ID namespace** | If the firm ID used in scoring is the same firm ID used in billing, a compromised or curious developer could cross-reference | Medium | Use separate internal identifiers for scoring and billing contexts. Or: accept the shared ID but enforce access controls and audit any cross-context queries. |
| **Implicit signals** | A firm that purchases "Enhanced Listing" gets more profile detail, which may lead to more user engagement, which may indirectly improve trust scores through community activity | Medium | Carefully analyze all indirect paths. Ensure that engagement metrics used in scoring are normalized against profile completeness. |
| **Organizational pressure** | A CEO or head of sales overrides the firewall for a "strategic" client | High | Written policy signed by founders; automated correlation monitoring; public commitment to firewall integrity |
| **Gradual erosion** | Over time, small "reasonable" changes each cross the boundary slightly — a billing field added to an analytics dashboard, a scoring tweak that "incidentally" helps verified firms | High | Annual external audit of the firewall; automated tests that check for any data flow between scoring and billing systems; circuit-breaker: if any correlation is detected, scoring updates are frozen until investigated |
| **Verification process as proxy** | If "PropVerify Verified" status requires paying for the verification process ($5K-$25K/year), and verified status influences trust scores, then payment → verification → higher score is an indirect path through the firewall | **Critical** | This is the hardest vector to close. The verification process MUST be separated from payment. A firm should be able to become "verified" through a free self-service process (opening API access); the $5K-$25K fee should be for the audit/consulting service, with no score impact beyond what any firm could achieve for free. If this separation is not credible, the entire B2B model is compromised. |

### Recommendation to Systems Architect

The B2B/trust score firewall requires:
- Separate databases (not just schemas)
- Separate service accounts and IAM roles
- No shared feature flag access
- Automated correlation testing (monthly statistical test: is there any significant correlation between B2B payment status and trust score changes?)
- Written policy and annual external audit
- **Critical**: The verification process must have a free self-service path. Paying for "Verification Process" must not unlock any scoring benefit that a firm couldn't achieve through the free path. This is the most important design decision for PropVerify's credibility.

### Verdict

The proposed architectural separation is **sound in principle but requires disciplined implementation**. The most dangerous breach vector is not a technical hack — it's the gradual organizational erosion where "reasonable" business decisions accumulate into a correlated system. The verification-as-proxy vector is particularly dangerous and needs explicit architectural resolution from the Systems Architect and Incentive Designer.

---

## 8. Residual Risk Register

| # | Risk | Why Accepted | Monitoring Plan | Trigger for Reassessment |
|---|------|-------------|-----------------|--------------------------|
| R1 | AI-generated evidence will become indistinguishable from real screenshots within 12-18 months | Screenshot-based verification is a bridge to API-based verification; the confidence tiering system manages user expectations | Track false positive/negative rates in image forensics pipeline; monitor AI image generation capabilities quarterly | False negative rate exceeds 30%; or a major fraud incident involving AI-generated evidence |
| R2 | Sophisticated Sybil attacks using real stolen identities and residential proxies can evade current detection | Detection scales with investment; current controls raise the cost of attack significantly; accepted at pre-revenue scale | Monitor for behavioral clustering; track identity verification failure rates by region; watch fraud marketplace activity | Evidence of a successful large-scale Sybil attack; or identity fraud reports exceed 5% of Tier 3 verifications |
| R3 | Legal threats from hostile firms may impose disproportionate costs on a pre-revenue startup | Legal exposure is inherent to the business model; factual content and press-freedom jurisdiction reduce risk; legal defense fund mitigates cost | Track legal threats received; monitor legal costs as % of revenue; track similar cases (bloggers sued by financial firms) | Legal costs exceed 15% of revenue; or a judgment against PropVerify in a key jurisdiction |
| R4 | Insider corruption of the B2B/trust score firewall may not be detectable early enough | Automated correlation monitoring and annual audits reduce detection time; transparency reports create accountability | Monthly correlation tests; annual external audit; employee exit interviews | Any statistically significant correlation detected; or a credible whistleblower report |
| R5 | Incentivized (paid) positive verifications using real evidence are fundamentally difficult to detect | This is an unsolved problem across all review platforms; algorithmic dampening and multi-signal scoring reduce impact; accepted as an ongoing arms race | Monitor submission spike patterns; track "single-purpose" accounts; watch for community reports | Credible evidence that a firm successfully inflated its score through paid verifications, leading to trader losses |
| R6 | Emerging market identity verification will have higher fraud rates than Western markets | Identity infrastructure in these markets is genuinely less mature; tiered verification manages this by giving lower weight to lower-tier verifications; accessibility must not be sacrificed for security | Track verification fraud rates by region; compare trust score accuracy across regions | Fraud rate in any region exceeds 3x the global average; or community trust in emerging market data drops measurably |
| R7 | The trust score algorithm will be partially reverse-engineered by sophisticated firms | Any observable scoring system can be modeled; multi-dimensional ensemble scoring and periodic rotation make full gaming expensive | Monitor for systematic probing behavior; track score distribution stability; watch for firms with suspiciously optimized scores | Evidence that a firm has successfully gamed scores to the detriment of users |
| R8 | No dedicated security team until Phase D — security depends on engineering discipline | Pre-revenue startup cannot afford a security hire; phased roadmap prioritizes highest-risk controls; pen test at Day Two provides external validation | Track security incidents; monitor vulnerability scan results; evaluate security debt quarterly | First security incident with user impact; or reaching $1M ARR (whichever comes first) — hire a security lead |
| R9 | Platform availability during hostile firm DDoS attacks | CDN-level DDoS protection handles volumetric attacks; application-level attacks may degrade service | Monitor uptime; track DDoS attempts; test failover to static cached site | Downtime exceeds 4 hours from a targeted attack |
| R10 | Data breach exposing trader PII (especially identity documents) | Encryption at rest and in transit; minimize data retention (verify and delete documents); access controls and audit logging | Monitor for unauthorized data access; regular access reviews; breach detection tooling | Any unauthorized access to PII store; or regulatory requirement for additional controls |

---

## 9. Summary: Top 3 Business-Killing Security Risks

### 1. Trust Score Credibility Collapse

If PropVerify's trust scores are perceived as manipulable — through Sybil attacks, paid verifications, or B2B payment correlation — the entire business dies. PropVerify's only asset is credibility. Every design decision, from the scoring algorithm to the B2B firewall to the identity verification system, exists to protect this credibility. This is not a "security" risk in the traditional sense; it is an existential business risk with security dimensions.

**What the Systems Architect must account for**: The scoring service must be architecturally isolated from billing. The verification process must have a free self-service path so that paying for verification does not create an indirect path to higher scores.

**What the Incentive Designer must account for**: The incentive system must not create pathways where gaming the scoring system is economically rational for firms. The cost of gaming must exceed the benefit at every point on the curve.

### 2. Legal/Operational Attack by Hostile Firms

PropVerify publishes negative information about financial firms with real revenue at stake. Firms have already demonstrated willingness to send legal threats to bloggers. A coordinated legal/operational attack (cease-and-desist + DMCA + regulatory complaint + social media campaign) could overwhelm a pre-revenue startup. This threat is unique to PropVerify's domain — most SaaS startups don't face adversaries who are both well-funded and directly harmed by the product's success.

**What the Systems Architect must account for**: Infrastructure must be resilient (mirrors, backup hosting, CDN). Content must be backed by auditable data trails. The platform must be able to survive a hosting provider takedown.

**What the Incentive Designer must account for**: The scoring methodology must be defensible in court. Every score must be reproducible from auditable inputs. No editorial discretion in scoring — purely algorithmic.

### 3. Evidence Integrity Erosion (Screenshot Problem)

Trader-submitted screenshots are the primary evidence source at Day Two launch, and they are trivially easy to fabricate. AI-generated evidence will make image forensics unreliable within 12-18 months. If the evidence base becomes contaminated with enough fake submissions, the trust scores lose their foundation. The confidence tiering system (Community-Reported < Cross-Verified < API-Verified) mitigates user expectations, but the underlying data quality problem remains until API-based verification achieves critical mass.

**What the Systems Architect must account for**: The architecture must be designed from Day One to support API-based verification as the primary evidence channel. Screenshot-based evidence is a bridge, not the destination. The data model must clearly differentiate evidence tiers.

**What the Incentive Designer must account for**: Incentives must reward API-based verification over screenshot submission. Traders using firms with API integrations should receive more platform benefits than traders submitting screenshots.

---

## 10. Cross-Agent Security Requirements

### For the Systems Architect

1. **Scoring microservice must be physically isolated**: Separate database, separate credentials, separate deployment pipeline, no access to billing or CRM data.
2. **Evidence store must be append-only**: Once submitted, evidence cannot be modified. All mutations are logged.
3. **Audit trail must be immutable**: Use append-only storage for all trust-relevant computations.
4. **Infrastructure must survive hostile takedown**: CDN, backup hosting, DNS redundancy, data mirrors.
5. **Data model must separate PII, public data, evidence, and billing**: Four distinct data domains with enforced boundaries.
6. **API-based verification must be the primary evidence path by Day Two+6 months**: Screenshots are a temporary bridge.

### For the Incentive Designer

1. **Trust score algorithm must use multi-dimensional ensemble scoring**: No single input should have enough weight to be gameable in isolation.
2. **Verification must have a free self-service path**: If paying for verification improves scores, the B2B firewall is breached.
3. **Incentives must make Sybil attacks economically irrational**: The cost of creating N fake accounts that survive detection must exceed the score benefit.
4. **Review reputation weighting must penalize single-firm reviewers**: Accounts that only review one firm should have reduced weight.
5. **Algorithmic dampening must handle submission spikes**: Sudden increases in positive data for a specific firm should be automatically discounted until verified.
6. **Incentive designers should model the "firm as adversary" scenario explicitly**: What is the optimal strategy for a firm with $100K to spend on gaming PropVerify? Design the system so that $100K spent on gaming produces less benefit than $100K spent on actually improving payout reliability.

---

*End of Security & Fraud Assessment v1.0. Ready for challenge round.*
