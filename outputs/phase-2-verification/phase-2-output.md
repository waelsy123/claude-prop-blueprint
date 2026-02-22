# Phase 2: Verification & Incentive Design — PropVerify

---

## 1. Technical Architecture

### System Overview

PropVerify is fundamentally a **data aggregation, verification, and scoring platform**. The architecture prioritizes simplicity at launch with clear extension points. This is not a trading platform — it does not execute trades, hold funds, or manage accounts.

```
┌──────────────────────────────────────────────────────────────────┐
│                        CLIENT LAYER                              │
│  ┌──────────┐  ┌──────────────┐  ┌───────────────────────────┐  │
│  │ Web App  │  │ Mobile (PWA) │  │ API (Partners/Affiliates) │  │
│  │ (Next.js)│  │              │  │                           │  │
│  └────┬─────┘  └──────┬───────┘  └────────────┬──────────────┘  │
│       └───────────────┬┘                       │                 │
└───────────────────────┼────────────────────────┘                 │
                        ▼                                          │
┌──────────────────────────────────────────────────────────────────┐
│                      API GATEWAY (Cloudflare / Nginx)            │
│                   Rate limiting, Auth, CDN                       │
└───────────────────────────────┬──────────────────────────────────┘
                                ▼
┌──────────────────────────────────────────────────────────────────┐
│                    APPLICATION LAYER                              │
│  ┌───────────────┐  ┌─────────────┐  ┌────────────────────┐     │
│  │ Firm Service  │  │ Review &    │  │ Scoring Engine     │     │
│  │ (profiles,    │  │ Submission  │  │ (rating calc,      │     │
│  │  rules, data) │  │ Service     │  │  trend analysis)   │     │
│  └───────┬───────┘  └──────┬──────┘  └─────────┬──────────┘     │
│  ┌───────────────┐  ┌─────────────┐  ┌────────────────────┐     │
│  │ User Service  │  │ Verification│  │ Notification       │     │
│  │ (auth, prefs, │  │ Pipeline    │  │ Service (alerts,   │     │
│  │  reputation)  │  │ (evidence   │  │  digests, webhooks)│     │
│  └───────┬───────┘  │  processing)│  └─────────┬──────────┘     │
│          │          └──────┬──────┘            │                 │
└──────────┼─────────────────┼──────────────────┼─────────────────┘
           ▼                 ▼                  ▼
┌──────────────────────────────────────────────────────────────────┐
│                      DATA LAYER                                  │
│  ┌────────────────┐  ┌──────────────┐  ┌─────────────────────┐  │
│  │ PostgreSQL     │  │ Redis        │  │ Object Storage (S3) │  │
│  │ (primary DB)   │  │ (cache,      │  │ (evidence files,    │  │
│  │                │  │  sessions,   │  │  screenshots,       │  │
│  │                │  │  rate limits)│  │  documents)         │  │
│  └────────────────┘  └──────────────┘  └─────────────────────┘  │
└──────────────────────────────────────────────────────────────────┘
```

### Architecture Decision Records

#### ADR-001: Monolith-First Architecture

- **Context**: PropVerify is an early-stage product with uncertain requirements. We need to ship fast, iterate quickly, and avoid operational complexity.
- **Options Considered**:
  1. Microservices from Day 1
  2. Monolith with clear module boundaries (chosen)
  3. Serverless functions (Lambda/Cloudflare Workers)
- **Decision**: Monolith deployed as a single service, with logical module separation (Firm, Review, Scoring, User, Verification, Notification). Modules communicate through internal function calls, not network requests.
- **Rationale**: Microservices add operational overhead (service discovery, distributed tracing, deployment coordination) that is not justified at our scale. A well-structured monolith can be decomposed later if specific modules need independent scaling.
- **Consequences**: Simpler deployment and debugging. All modules share a database, which means schema changes affect everything. Scaling is vertical first (bigger instance) then horizontal (read replicas, caching).
- **Reversibility**: Medium. Module boundaries are designed to allow future extraction into services, but it requires work.

#### ADR-002: PostgreSQL as Primary Database

- **Context**: We need to store structured data (firms, reviews, scores, users) with complex queries (aggregations, time-series scoring, full-text search).
- **Options Considered**:
  1. PostgreSQL (chosen)
  2. MongoDB (document store)
  3. Supabase (managed Postgres with auth/realtime)
- **Decision**: PostgreSQL, hosted on a managed service (e.g., Supabase, Neon, or RDS). Supabase is a strong candidate because it bundles auth, realtime subscriptions, and storage.
- **Rationale**: Relational data model fits naturally (firms have many reviews, reviews have evidence, users have reputations). PostgreSQL's JSON columns handle semi-structured data (rule sets, firm metadata). Full-text search covers search needs without Elasticsearch.
- **Consequences**: Need to manage schema migrations. JSON queries are slower than native document stores for deeply nested data. Acceptable at our scale.
- **Reversibility**: Easy to swap hosting providers. Hard to switch away from PostgreSQL entirely (would require data migration).

#### ADR-003: Next.js Full-Stack Framework

- **Context**: We need a web application with server-side rendering (for SEO — critical for a review site), API routes, and a modern frontend.
- **Options Considered**:
  1. Next.js (React) (chosen)
  2. Remix
  3. SvelteKit
  4. Separate frontend (React SPA) + backend (Node/Python)
- **Decision**: Next.js with App Router. Server components for SEO-critical pages (firm profiles, score pages). Client components for interactive features (submission forms, dashboards). API routes for the submission and scoring engines.
- **Rationale**: SSR is critical for a review/rating site — Google indexing drives organic discovery. Next.js has the largest ecosystem, best hosting options (Vercel), and React's hiring pool is the deepest. A separate backend adds deployment complexity without clear benefit at this stage.
- **Consequences**: Tied to React ecosystem. Vercel hosting is convenient but creates vendor dependency. Can self-host if needed.
- **Reversibility**: Medium. React components are portable. Next.js-specific patterns (server components, API routes) would need rewriting.

#### ADR-004: Evidence-Based Verification Pipeline

- **Context**: The core value of PropVerify is that data is verified, not just self-reported. We need a verification system that is credible without being prohibitively expensive.
- **Options Considered**:
  1. Fully automated verification (OCR + pattern matching on screenshots)
  2. Community-based verification (peer review, Wikipedia-style)
  3. Hybrid: automated pre-processing + community verification + staff audit (chosen)
  4. Manual staff verification only
- **Decision**: Three-tier verification pipeline:
  - **Tier 1 — Automated**: OCR extraction from screenshots, metadata analysis, duplicate detection, consistency checks
  - **Tier 2 — Community**: Verified users with high reputation scores can validate/flag submissions
  - **Tier 3 — Staff audit**: Random sampling + all disputed submissions reviewed by staff
- **Rationale**: Pure automation is gameable (fake screenshots). Pure manual doesn't scale. Community verification adds a trust layer while staff audits maintain quality.
- **Consequences**: Community verification requires a reputation system. Staff auditing creates operational cost that scales with submission volume. Must design for the gaming scenario where firms or competitors submit false data.
- **Reversibility**: Easy to adjust tier ratios. Can increase automation as fraud detection improves.

### Data Model (Core Entities)

```
┌─────────────┐     ┌──────────────┐     ┌──────────────────┐
│    Firm      │────<│  FirmProfile │     │    FirmScore     │
│ (id, name,  │     │ (rules, fees,│     │ (overall, payout,│
│  website,   │     │  instruments,│     │  rule_clarity,   │
│  status)    │     │  versions)   │     │  community,      │
└──────┬──────┘     └──────────────┘     │  longevity,      │
       │                                  │  calculated_at)  │
       │                                  └──────────────────┘
       │
       │         ┌──────────────┐     ┌──────────────────┐
       └────────<│   Review     │────<│   Evidence       │
                 │ (user_id,   │     │ (type, file_url, │
                 │  firm_id,   │     │  ocr_data,       │
                 │  rating,    │     │  verification    │
                 │  category,  │     │  _status,        │
                 │  text,      │     │  verified_by)    │
                 │  verified)  │     └──────────────────┘
                 └──────┬──────┘
                        │
┌─────────────┐         │
│    User     │─────────┘
│ (id, email, │
│  reputation,│     ┌──────────────────┐
│  role,      │────<│ PayoutReport     │
│  tier)      │     │ (firm_id,        │
└─────────────┘     │  amount,         │
                    │  currency,       │
                    │  date_requested, │
                    │  date_received,  │
                    │  evidence_id,    │
                    │  verified)       │
                    └──────────────────┘
```

**Key relationships:**
- A Firm has one Profile (versioned — rule changes are tracked)
- A Firm has one computed Score (recalculated periodically)
- Users submit Reviews with Evidence (screenshots, statements)
- Users submit PayoutReports (verified payout claims)
- Scores are computed from aggregated Reviews, PayoutReports, and metadata

### Infrastructure Cost Estimate

| Scale | Users | Monthly Cost | Key Drivers |
|---|---|---|---|
| Launch (Month 1-3) | 1K-5K | $100-$300/mo | Supabase free/pro tier, Vercel hobby/pro |
| Early Growth (Month 4-12) | 5K-50K | $300-$1,500/mo | Database scaling, object storage, CDN |
| Growth (Year 2) | 50K-200K | $1,500-$5,000/mo | Database compute, storage, staff tooling |
| Scale (Year 3) | 200K-1M | $5,000-$15,000/mo | Read replicas, caching layer, ML pipeline |

These costs are deliberately low because the architecture is simple. PropVerify is a CRUD application with a scoring engine — not a real-time trading platform.

---

## 2. Scoring Engine Design

### Firm Scoring Methodology

PropVerify's core product is the **Firm Score** — a composite rating that is transparent, reproducible, and resistant to manipulation.

#### Score Components

| Component | Weight | Data Source | What It Measures |
|---|---|---|---|
| **Payout Reliability** | 30% | Verified payout reports | % of funded traders who report receiving payouts, average payout time |
| **Rule Clarity** | 20% | Rule documentation analysis + community reports | Consistency of rules, frequency of retroactive changes, clarity of documentation |
| **Longevity & Stability** | 15% | Historical data, domain age, operational continuity | How long the firm has operated, any interruptions or ownership changes |
| **Community Sentiment** | 15% | Aggregated reviews, trend analysis | Net sentiment score, trend direction (improving or declining) |
| **Transparency** | 10% | Self-reported data, cooperation with PropVerify | Does the firm share data? Respond to disputes? Participate in verification? |
| **Value** | 10% | Fee analysis relative to payouts and rules | Challenge cost vs. payout potential, fee fairness relative to competitors |

#### Score Calculation

```
FirmScore = Σ (component_score × weight)

Each component scored 0-100 based on:
- Statistical analysis of submitted data
- Bayesian adjustment for sample size (firms with few reviews get pulled toward average)
- Time decay (recent data weighted more than old data)
- Outlier detection (extreme submissions flagged for review)
```

**Critical design choice**: Scores use Bayesian averaging to handle small sample sizes. A firm with 2 perfect reviews should NOT score higher than a firm with 200 good reviews. The prior pulls toward the industry average until sufficient data exists to deviate.

#### Anti-Gaming Measures for Scoring

| Attack | How It Works | Countermeasure |
|---|---|---|
| Astroturfing (fake positive reviews) | Firm creates accounts to submit fake positive data | Reputation weighting — new accounts with no history have low weight. Cluster detection for coordinated submissions. |
| Smear campaigns (fake negative reviews) | Competitor submits fake negative data | Evidence requirements for negative claims. Pattern detection for coordinated attacks. Dispute process. |
| Selective evidence submission | Firm encourages only happy traders to submit | Bayesian averaging pulls toward baseline. Score methodology is transparent — selection bias is a known limitation documented publicly. |
| Review bombing | Coordinated campaign to tank a score | Rate limiting on submissions. Anomaly detection (sudden spike in negative reviews). Automatic flagging for staff review. |

---

## 3. Incentive System Design

### Actor Map

| Actor | Objectives | Actions Available | Information | Alignment with PropVerify |
|---|---|---|---|---|
| **Trader (free)** | Find reliable firm, avoid scams | Read scores, read reviews | Public scores and basic data | High — more data = better decisions |
| **Trader (paid)** | Deep intelligence, alerts, comparisons | All free actions + premium features | Full data, alerts, historical trends | High — paying for value |
| **Trader (contributor)** | Help community + earn reputation | Submit reviews, evidence, payout reports | Own trading data | Medium — depends on effort/reward balance |
| **Prop Firm (good)** | Attract traders, differentiate from scams | Claim profile, submit data, respond to reviews, buy verified badge | Own operational data | High — transparency benefits good firms |
| **Prop Firm (bad)** | Suppress negative data, inflate scores | Fake reviews, legal threats, astroturfing | Internal knowledge of own practices | Adversarial — must be defended against |
| **Affiliate/Creator** | Generate referral income | Link to PropVerify data, embed scores | Public PropVerify data | Medium — aligned if referral program works |

### Core Incentive Mechanisms

#### Mechanism 1: Reputation Points

- **Desired Behavior**: Traders submit accurate, evidence-backed reviews and payout reports
- **How It Works**:
  - Submit a review: +5 base points
  - Attach evidence (screenshot, statement): +10 points
  - Evidence passes verification: +20 points
  - Review upvoted by other verified users: +2 per upvote
  - Evidence flagged as fraudulent: -50 points + account review
- **Why It's Optimal for Contributors**: Reputation unlocks platform privileges (Tier 2 verification powers, premium features, early access). Points are non-transferable and non-monetary — they represent trust, not currency.
- **Gaming Vectors**:
  - Farming points with low-effort reviews → Mitigated by evidence requirements for meaningful points
  - Colluding to upvote each other → Mitigated by cluster detection and upvote weighting by voter reputation
  - Creating multiple accounts → Mitigated by email/phone verification + behavioral fingerprinting
- **Edge Cases**: A trader who submits genuinely accurate but negative data about a firm should not be penalized if the firm disputes it. Dispute resolution process must protect honest contributors.

#### Mechanism 2: Firm Verification Badge

- **Desired Behavior**: Prop firms cooperate with PropVerify, share data, respond to disputes
- **How It Works**:
  - Firm claims and verifies their profile (domain verification, basic KYB)
  - Firm provides operational data (payout statistics, rule documentation)
  - PropVerify conducts baseline verification
  - Firm receives "PropVerify Verified" badge — displayed on their profile and embeddable on their website
  - Badge tiers: Basic (claimed profile), Verified (data shared), Premium (audited)
- **Why It's Optimal for Firms**: The badge is a trust signal that reduces CAC. Traders searching PropVerify see the badge and have higher confidence. Firms without the badge look suspicious by comparison.
- **Gaming Vectors**:
  - Firm provides selective data (only good months) → Ongoing monitoring + community data serves as check
  - Firm gets badge then degrades service → Badge renewal is periodic (quarterly), based on continued metrics
- **Revenue**: Badge subscriptions at $300-$2,000/month depending on tier

#### Mechanism 3: Transparent Affiliate Program

- **Desired Behavior**: Content creators drive traffic to PropVerify and recommend verified firms
- **How It Works**:
  - Affiliates earn commission on Premium subscriber sign-ups referred to PropVerify (NOT on prop firm challenge purchases)
  - This aligns incentives: affiliates benefit from PropVerify's subscriber base, not from pushing specific firms
  - If PropVerify also runs firm referral links, they are clearly labeled and affiliate income is disclosed on the firm's profile page
- **Why It's Different**: Traditional prop firm affiliates earn from challenge sales → incentive to recommend any firm. PropVerify affiliates earn from PropVerify subscriptions → incentive to promote the platform's value, not specific firms.
- **Gaming Vectors**:
  - Self-referrals → Standard affiliate fraud detection (IP matching, device fingerprinting)
  - Content that misrepresents PropVerify → Brand guidelines + monitoring

### Behavioral Design Elements

| Behavior Target | Psychological Lever | Mechanism | Ethical Assessment |
|---|---|---|---|
| First review submission | Endowed progress (show progress bar at 20% for having an account) | "Your profile is 20% complete — submit your first review to unlock comparison tools" | Transparent — user sees what's locked and why |
| Regular contributions | Variable reward schedule | Monthly "Top Contributors" recognition + random premium feature unlocks for quality submissions | Low manipulation risk — rewards quality, not quantity |
| Firm profile claiming | Loss aversion | "23 traders have reviewed your firm. Claim your profile to respond." Email to firm operators. | Standard practice (Yelp, Glassdoor, G2 all do this) |
| Premium conversion | Social proof + trial | "8,500 traders used PropVerify data before their last challenge purchase. Try Premium free for 7 days." | Transparent — real data, standard trial |

---

## 4. Security & Fraud Assessment

### Threat Model Summary

#### Top Threats (Ranked by Risk Score)

| # | Threat | Category | Likelihood | Impact | Risk Score | Mitigation |
|---|---|---|---|---|---|---|
| 1 | Prop firm submits fake positive reviews at scale | Data Integrity | 5 | 5 | 25 | Reputation system, cluster detection, evidence verification, staff audit sampling |
| 2 | Competitor launches smear campaign with fake negative reviews | Data Integrity | 4 | 5 | 20 | Evidence requirements, anomaly detection, dispute resolution, rate limiting |
| 3 | Firm sends legal threat / SLAPP suit over negative rating | Legal/Operational | 4 | 4 | 16 | Legal protections (Section 230, fair comment), legal defense fund, transparent methodology |
| 4 | Account takeover of high-reputation users | Identity | 3 | 4 | 12 | MFA, session management, anomalous behavior detection |
| 5 | Data scraping by competitors | Information Disclosure | 4 | 3 | 12 | Rate limiting, bot detection, terms of service, technical anti-scraping measures |
| 6 | Firm bribes or coerces traders to submit positive reviews | Data Integrity | 3 | 4 | 12 | Statistical analysis (detect correlated submission patterns), anonymous submission option |
| 7 | Screenshot/evidence fabrication (Photoshop/AI-generated) | Data Integrity | 4 | 3 | 12 | OCR consistency checks, metadata analysis, multi-evidence correlation, community verification |
| 8 | DDoS attack to take platform offline during controversy | Availability | 3 | 3 | 9 | Cloudflare, CDN, static fallback pages |
| 9 | Insider threat (PropVerify employee manipulates scores) | Integrity | 2 | 5 | 10 | Audit logs, score calculation is deterministic from data, code review |
| 10 | PII exposure from evidence submissions (trader identity leaked) | Privacy | 3 | 4 | 12 | Auto-redaction of PII in screenshots (OCR-based), clear submission guidelines, privacy-first defaults |

### Key Fraud Scenarios

#### Scenario: Coordinated Astroturfing

- **Description**: A prop firm hires freelancers or uses employees to create 50-100 PropVerify accounts and submit positive reviews with fabricated evidence
- **Detection Signals**: Account creation timing clusters, similar writing patterns (NLP analysis), evidence metadata consistency, IP/device overlap, new accounts with immediate high-quality evidence (suspicious)
- **Prevention**: Progressive reputation weighting (new accounts contribute minimal score impact for first 60 days), email verification, phone verification for evidence submission, minimum account age for reviews to count toward scores
- **Residual Risk**: Sophisticated long-game astroturfing (accounts aged over months) is hard to detect. Mitigated by community verification layer and statistical outlier detection.

#### Scenario: Legal Intimidation

- **Description**: A firm with a poor score sends a cease-and-desist or files a defamation lawsuit to force removal of negative data
- **Detection Signals**: Legal communication from firm
- **Prevention**: All scores are computed from user-submitted data using a published methodology. PropVerify does not author opinions — it aggregates and presents community data. This is protected under Section 230 (US) and equivalent frameworks. Transparent methodology publication demonstrates absence of malice.
- **Response**: Pre-drafted legal response template. Legal defense budget in operating costs. Public transparency about legal threats (with appropriate limitations) — firms that sue rating platforms generate negative PR.
- **Residual Risk**: Lawsuit in a jurisdiction with weak platform protections (UK defamation law is plaintiff-friendly). Mitigated by corporate structure (discussed in Phase 3).

#### Scenario: Evidence Fabrication

- **Description**: Users submit Photoshopped screenshots or AI-generated trading statements to inflate or deflate a firm's score
- **Detection Signals**: EXIF metadata inconsistencies, OCR extraction anomalies, screenshot resolution/format inconsistencies with the platform they claim to be from, cross-referencing with known platform UI versions
- **Prevention**: Multi-evidence correlation (require multiple evidence types for high-weight submissions), metadata analysis pipeline, community verification by experienced users, periodic random staff audits
- **Residual Risk**: High-quality fabrication is increasingly easy with AI tools. Long-term solution: direct API integration with trading platforms for automated verification (eliminate screenshot reliance).

### Security Roadmap

| Phase | Controls | Why Now |
|---|---|---|
| **Launch** | Email verification, rate limiting, HTTPS everywhere, input sanitization, basic bot detection, EXIF analysis for evidence | Table stakes — must be present at launch |
| **Month 3-6** | MFA option, reputation system live, anomaly detection on submissions, automated PII redaction | First meaningful data integrity controls |
| **Month 6-12** | NLP-based review analysis (detect coordinated writing), advanced cluster detection, staff audit workflow, dispute resolution system | Scaling data integrity as volume grows |
| **Year 2+** | Direct platform API integrations (eliminate screenshot reliance), ML-based fraud scoring, behavioral analytics | Technical moat — reduces reliance on screenshots |

---

## 5. Monitoring & Metrics (Data Analyst)

### Verification System Health

| Metric | Definition | Target | Alert Threshold |
|---|---|---|---|
| Evidence verification rate | % of submitted evidence that passes automated checks | >70% | <50% (may indicate tool issues or fraud spike) |
| Time to verification | Median time from submission to verification status | <24 hours (auto), <72 hours (community) | >48 hours auto, >7 days community |
| False positive rate | % of flagged-as-fraudulent submissions that are later confirmed legitimate | <10% | >20% |
| Dispute resolution time | Median time from dispute filed to resolution | <7 days | >14 days |
| Score stability | Standard deviation of firm scores over 30-day rolling window | Low volatility for established firms | Sudden >10 point swing in either direction |

### Incentive System Health

| Metric | Definition | Target | Alert Threshold |
|---|---|---|---|
| Submission rate | New reviews + payout reports per day | Growing MoM | Declining for 2+ consecutive weeks |
| Evidence attachment rate | % of reviews that include evidence | >50% | <30% |
| Contributor concentration | % of submissions from top 10% of users | <40% | >60% (over-reliance on few contributors) |
| Reputation gaming detection | Flagged suspicious reputation activity per week | Declining | Increasing for 2+ consecutive weeks |
| Firm badge retention | % of verified firms that renew quarterly | >80% | <60% |

### Data Collection Requirements

| Data Point | Collection Method | Storage | Privacy Impact |
|---|---|---|---|
| Reviews (text + ratings) | User form submission | PostgreSQL | Low (public data) |
| Evidence (screenshots, PDFs) | File upload | S3 with auto-PII-redaction | High — must redact PII before storage |
| Payout reports (amount, timing) | Structured form | PostgreSQL | Medium — financial data, anonymized in aggregation |
| User behavior (page views, searches) | Analytics events | Analytics service (Plausible/PostHog) | Medium — requires privacy-compliant tracking |
| Firm profile data (rules, fees) | Staff data entry + web scraping + firm submission | PostgreSQL (versioned) | Low (public data) |

---

## 6. Domain Validation (Domain Expert)

### Design Validation Against Industry Reality

| Design Decision | Domain Assessment |
|---|---|
| Screenshot-based evidence at launch | **Realistic.** This is how traders already share payout proofs on Discord/Twitter. They're used to it. OCR + community verification is a reasonable starting point. Long-term, platform API integration is the goal, but screenshots get you to market. |
| Bayesian scoring with sample size adjustment | **Smart.** This prevents the common complaint about review platforms — a firm with 2 five-star reviews shouldn't outrank a firm with 200 four-star reviews. Traders will understand and appreciate this if the methodology is published. |
| Firm verification badges | **High demand.** Legitimate firms are desperate for differentiation. FTMO publishes payout statistics specifically because it builds trust. A third-party badge is more credible than self-published data. |
| Reputation-based contribution system | **Needs careful calibration.** Traders are skeptical of gamification. If the reputation system feels like engagement farming (LinkedIn-style), it will lose credibility. Points should be invisible — reputation should manifest as privileges (verification powers, badge next to name), not as a visible score to maximize. |
| Transparent affiliate model (affiliate earns from PropVerify subscriptions, not firm referrals) | **Genuinely differentiated.** No one in the space does this. The standard affiliate model is corrupt, and the community knows it. This will be a trust signal if communicated clearly. |

### Industry-Specific Technical Requirements

1. **MetaTrader screenshot recognition**: MT4/MT5 have distinctive UI elements. OCR should recognize these platform-specific layouts for automated extraction of account number, balance, profit, dates.
2. **cTrader statement format**: cTrader generates PDF statements with a consistent format. Parser should handle these.
3. **Firm rule versioning**: Rules change frequently. PropVerify must snapshot firm rules at regular intervals and diff them. "This firm changed their consistency rule on [date]" is extremely valuable information.
4. **Multi-currency handling**: Prop firms operate in USD, EUR, GBP. Payout data must normalize to a common currency for comparison.

---

## 7. Technical Risks & Open Questions

| Risk | Severity | Mitigation |
|---|---|---|
| Screenshot verification is too unreliable at scale | High | Plan migration path to platform API integrations; design evidence model to support multiple evidence types |
| Firms refuse to engage (no badge revenue) | Medium | PropVerify works without firm cooperation — community data is the foundation. Badges are upside, not dependency. |
| Data quality is too low to produce meaningful scores | High | Launch with curated seed data + strict verification. Better to have 20 high-quality firm profiles than 200 empty ones. |
| OCR accuracy insufficient for automated checks | Medium | Use proven OCR services (Google Vision, AWS Textract). Build validation rules for known platform UI formats. Accept that automation is a filter, not a verdict — community + staff handle edge cases. |
| Scoring methodology is contested by the community | Medium | Publish methodology before launch. Accept community feedback. Iterate publicly. Transparency is the defense. |

**Open questions for Phase 3 (Legal):**
- What legal protections apply to a rating/review platform in US, EU, UK?
- What are the disclosure requirements for firms operating a data-aggregation business?
- If PropVerify receives affiliate revenue from rated firms, does this create legal liability?
- What corporate structure best protects against SLAPP suits?
