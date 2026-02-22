# Phase 4: Growth & Adoption Strategy — PropVerify

---

## 1. Target Audience Segments (Refined)

| Segment | Size Estimate | Behavior | Acquisition Priority | Why |
|---|---|---|---|---|
| **Research-first traders** (1-3 yr experience, burned before) | 800K-1.5M globally | Search before buying, 2-5 hours research per challenge purchase | **#1 — Beachhead** | Highest intent, most pain, most likely to contribute data |
| **Active multi-challenge traders** | 200K-500K | Buy 5-10+ challenges/year, optimize for payout speed and reliability | **#2 — Power users** | High data contribution potential, premium conversion likely |
| **Prop firm operators (legitimate)** | 200-500 firms | Seeking differentiation, willing to pay for credibility signals | **#3 — Revenue** | Badge revenue, profile claiming drives platform activity |
| **Trading content creators** | 10K-50K | YouTube, Twitter/X, Discord — create content about prop firms | **#4 — Distribution** | Force multiplier — their content drives trader acquisition |
| **Aspiring traders (beginners)** | 2-3M | Still learning, impressionable, low budget | **Deprioritize** | High volume but low conversion, low data quality, high support cost |

---

## 2. Channel Strategy

| Channel | Audience Fit | CAC Estimate | Scalability | Priority | Timeline |
|---|---|---|---|---|---|
| **SEO — firm-specific keywords** | Research-first traders searching "[Firm] review" | $1-$3 (organic) | High (thousands of firm-specific keywords) | **#1** | Month 1+ (compounds over time) |
| **Trading Discord/Telegram communities** | Active traders, multi-challenge buyers | $3-$8 (community manager time) | Medium (labor-intensive but high-trust) | **#2** | Month 1+ |
| **Twitter/X trading community** | Content creators, active traders, influencers | $2-$5 (organic content) | Medium-High | **#3** | Month 1+ |
| **YouTube (own channel + partnerships)** | Research-first traders, beginners | $5-$15 (production cost per acquisition) | High (evergreen content) | **#4** | Month 2+ |
| **Reddit (r/proptrading, r/Forex, r/FuturesTrading)** | Research-first traders, skeptical experienced traders | $1-$4 (organic) | Medium (algorithmic, requires authentic engagement) | **#5** | Month 1+ |
| **Paid search (Google Ads)** | High-intent traders searching for firm reviews | $8-$20 | High but expensive | **#6** | Month 6+ (when conversion data exists) |
| **Affiliate program (PropVerify affiliates)** | Content creators | $15-$30 (per paid subscriber) | High | **#7** | Month 3+ |

### Channel Deep-Dive: SEO (Top Priority)

- **Why**: PropVerify's core use case IS search. Traders Google "[Firm Name] review" or "[Firm Name] payout proof" before buying. This is the highest-intent, lowest-cost acquisition channel.
- **How**:
  - Create an individual page for every prop firm (200-500 firms at launch), optimized for "[Firm Name] review," "[Firm Name] payout," "[Firm Name] legit"
  - Each page is structured data (scores, tables, user reviews) — Google favors this in snippets
  - Publish comparison pages: "FTMO vs Funded Next," "Best prop firms for futures," "Prop firms that actually pay"
  - Publish educational content: "How to verify a prop firm," "Red flags in prop firm rules," "Prop firm payout guide"
  - Target long-tail keywords with minimal competition — the prop firm SEO space is dominated by affiliate sites with poor content
- **Metrics**: Organic traffic, keyword rankings, click-through rate from SERP, on-page conversion to signup
- **Risks**: SEO takes 3-6 months to compound. Google algorithm changes could affect rankings. Affiliate sites with older domains have authority advantage.
- **Budget**: $0 (organic effort) to $2K/month (freelance SEO content writer)

### Channel Deep-Dive: Discord/Telegram Communities

- **Why**: This is where traders actually discuss prop firms daily. Conversations in trading Discords are the #1 driver of firm selection. Being present and useful here builds trust at the source.
- **How**:
  - Join 20-30 major trading Discord servers (not as a promotional account — as a genuine contributor)
  - When traders ask "is [Firm] legit?" or "has anyone been paid by [Firm]?", share PropVerify links as a data source
  - Create a PropVerify Discord server as a home base for contributors and data discussions
  - Build a Discord bot that can return PropVerify firm scores inline (`/propverify FTMO` → returns score summary)
- **Metrics**: Discord server members, bot usage, referral traffic from Discord
- **Risks**: Self-promotion in Discords is banned in many servers. Must add value first, link second. Getting banned from major servers would be damaging.
- **Budget**: $0-$1K/month (community manager time)

---

## 3. Onboarding & Activation Design (UX Designer)

### Activation Metric

**Activated user** = A user who has:
1. Created an account, AND
2. Searched for at least 2 firms AND viewed their score pages, OR
3. Submitted at least 1 review or payout report

This defines a user who has experienced the core value (accessing prop firm intelligence).

### Onboarding Flow

```
[Landing Page]
     │
     │  "Search any prop firm"
     │  [Search bar — no signup required]
     │
     ▼
[Firm Score Page] ← This is the "moment of magic"
     │
     │  Shows: Score, payout data, reviews, rule summary
     │  Free users see: overall score + 3 recent reviews
     │  Gated: detailed data, trends, comparisons, alerts
     │
     │  CTA: "Sign up free to see full data"
     │        "Compare with similar firms"
     │
     ▼
[Signup] (email + password, or Google/Discord OAuth)
     │
     │  No credit card required
     │  Immediately unlock: full firm profiles, comparison tool
     │
     ▼
[Post-Signup Prompt]
     │
     │  "Have you traded with a prop firm before?"
     │     → Yes: "Share your experience — help other traders"
     │            [Quick review submission form]
     │     → No:  "Here's how PropVerify helps you choose"
     │            [Guided tour of search + comparison]
     │
     ▼
[Activated User — in core product loop]
```

### Key UX Principles

1. **No signup wall for browsing.** Firm score pages are public and SEO-indexed. Users see value before signing up.
2. **Signup gates depth, not access.** Free users see the score. Signed-up users see the breakdown. Premium users see trends, alerts, and raw data.
3. **Contribution is prompted, not required.** After signup, prompt for a review if they have experience. Don't block anything behind contribution.
4. **Mobile-first.** Traders browse Discord on mobile → click a PropVerify link → land on firm page. This flow must work perfectly on a phone.

### Wireframe: Firm Score Page (Key Screen)

```
┌─────────────────────────────────────────┐
│  PropVerify          [Search] [Login]   │
├─────────────────────────────────────────┤
│                                         │
│  FTMO                    ┌───────────┐  │
│  propverify.com/firm/ftmo│  SCORE    │  │
│                          │   82/100  │  │
│  ✓ PropVerify Verified   │  ▲ +3 90d │  │
│  Est. 2015 · Prague, CZ  └───────────┘  │
│                                         │
├─────────────────────────────────────────┤
│  Payout      Rule       Community       │
│  Reliability Clarity    Sentiment       │
│  ████░ 88   ███░░ 72   ████░ 81        │
│                                         │
│  Longevity   Transparency  Value        │
│  █████ 94   ████░ 78     ███░░ 70      │
│                                         │
├─────────────────────────────────────────┤
│  📊 340 verified payouts reported       │
│  ⏱  Avg payout time: 8 days            │
│  📋 Last rule change: 47 days ago       │
│                                         │
├─────────────────────────────────────────┤
│  RECENT REVIEWS                         │
│  ┌─────────────────────────────────┐    │
│  │ ★★★★☆  "Paid within 10 days,   │    │
│  │ rules are strict but fair"      │    │
│  │ — verified trader · 12 days ago │    │
│  │ 📎 evidence attached            │    │
│  └─────────────────────────────────┘    │
│  ┌─────────────────────────────────┐    │
│  │ ★★★☆☆  "Consistency rule tripped│    │
│  │ me up — wish it was clearer"    │    │
│  │ — verified trader · 23 days ago │    │
│  └─────────────────────────────────┘    │
│                                         │
│  [See all 287 reviews →] 🔒 Sign up    │
│                                         │
├─────────────────────────────────────────┤
│  COMPARE: FTMO vs Funded Next vs ...    │
│  [Compare firms →] 🔒 Sign up          │
│                                         │
├─────────────────────────────────────────┤
│  RULE SUMMARY                           │
│  Challenge fee: $499 (100K account)     │
│  Profit split: 80/20                    │
│  Max drawdown: 10% / 5% daily           │
│  Min trading days: 4                    │
│  [Full rule breakdown →]                │
│                                         │
│  ⚠ Last rule change: "Consistency      │
│  requirement added on [date]"           │
│                                         │
├─────────────────────────────────────────┤
│  [Submit Your Review] [Report a Payout] │
└─────────────────────────────────────────┘
```

---

## 4. Trust-Building Roadmap

| Phase | Trust Signal | Implementation | Impact |
|---|---|---|---|
| **Pre-launch** | Published scoring methodology (open, auditable) | Blog post / docs page explaining exactly how scores are calculated | Establishes intellectual credibility. Invites community feedback. |
| **Pre-launch** | Seed data from known outcomes (backtested) | Score firms that have collapsed (MyForexFunds, etc.) to show the scoring system would have flagged them | "If PropVerify existed in 2023, traders would have seen MFF's declining score months before collapse" — powerful proof point |
| **Launch** | Community-driven data with transparent verification | Show verification status on every review. Distinguish "verified with evidence" from "unverified" | Users understand data quality. Trust is earned per-review, not claimed globally. |
| **Month 1-3** | First firm verification badges | Partner with 5-10 firms willing to be early "PropVerify Verified" participants | Social proof from firms cooperating signals legitimacy |
| **Month 3-6** | Track record of accuracy | Document cases where PropVerify scores predicted firm issues before they became public | Predictive accuracy is the ultimate trust signal |
| **Month 6-12** | Community governance advisory | Invite top contributors to a scoring methodology advisory committee | Community ownership builds loyalty and trust |
| **Year 2+** | Third-party audit of scoring methodology | Commission an independent audit of the scoring algorithm and data handling | Institutional credibility for firm partnerships and regulatory conversations |

---

## 5. Community Strategy

### Community Flywheel

```
Trader has bad experience with a firm
         │
         ▼
Searches for reviews → Finds PropVerify
         │
         ▼
Reads score page → Gets value → Signs up
         │
         ▼
Submits their own review/evidence → Earns reputation
         │
         ▼
Becomes trusted contributor → Gains verification powers
         │
         ▼
Tells other traders about PropVerify (organic word-of-mouth)
         │
         ▼
More data → Better scores → More searchers find value
         │
         └──────────→ (Loop repeats)
```

### Platform Selection

| Platform | Purpose | Priority |
|---|---|---|
| **PropVerify.com** | Primary product — firm scores, reviews, comparisons | Core |
| **Discord server** | Community hub for contributors, discussions, early feedback | High |
| **Twitter/X** | Public-facing content, firm score updates, industry commentary | High |
| **Reddit** | Organic engagement in existing trading communities | Medium |
| **YouTube** | Long-form content, firm deep-dives, educational content | Medium |
| **Email newsletter** | Weekly digest of score changes, new reviews, industry news | Medium |

### Community Moderation Approach

- **Principle**: Moderate for fraud, not opinion. Negative reviews are protected as long as they're honest.
- **Automated**: Spam detection, duplicate submission detection, profanity filter
- **Community**: High-reputation users can flag suspicious content for review
- **Staff**: All flagged content reviewed within 48 hours. All firm dispute claims reviewed within 72 hours.
- **Transparency**: Moderation decisions are documented. Removed content shows reason for removal. Firms cannot pay to remove reviews.
- **Crisis playbook**: If a firm sends a legal threat, responds with documented methodology and legal basis. If a moderation decision generates community backlash, respond publicly with reasoning.

---

## 6. Go-to-Market Sequence

| Phase | Duration | Activities | Goals | Budget |
|---|---|---|---|---|
| **Pre-launch** | 6-8 weeks | Build MVP with 50 firm profiles using public data. Publish scoring methodology. Backtest against known firm failures. Seed Discord community with 50-100 beta users from trading communities. | 50 firm profiles, scoring methodology published, 100 beta users, initial data submissions | $0-$500 |
| **Soft launch** | Weeks 8-12 | Launch publicly with beta label. Focus on SEO (publish all firm pages). Engage in 10-20 Discord communities. Post on Reddit and Twitter. Collect feedback aggressively. | 1,000 registered users, 200 reviews submitted, 20 firm pages with meaningful data | $500-$1,500 |
| **Public launch** | Month 3-4 | Remove beta label. Launch firm verification badge program. Publish first "PropVerify Prop Firm Report" (quarterly industry analysis). Reach out to 5 mid-tier trading YouTubers for honest reviews of PropVerify. | 5,000 registered users, 10 firms with verification badges, press/content coverage | $2,000-$5,000 |
| **Growth phase** | Month 4-12 | Scale SEO content (comparison pages, guides). Launch premium subscription. Launch affiliate program for PropVerify. Build Discord bot for trading communities. Begin targeted YouTube ad experiments. | 20,000-50,000 registered users, 500-2,000 paid subscribers, 20-50 verified firms | $3,000-$10,000/mo |
| **Scale** | Year 2 | Expand to additional prop firm markets (crypto, futures). International expansion. Launch API for partners. Consider paid acquisition at scale. | 100,000+ users, 5,000+ paid subscribers, industry-standard reference | $10,000-$30,000/mo |

---

## 7. Referral & Engagement Mechanics (Incentive Designer)

### Referral Program Design

- **Mechanic**: Registered users get a referral link. When a referred user signs up AND submits their first verified review, the referrer gets 1 month of Premium free.
- **Why "review required"**: Prevents spam referrals. Ensures referred users contribute data. Aligns referral incentive with platform health.
- **Gaming analysis**: Could users create fake accounts and submit minimal reviews? → Minimum review quality threshold (100+ characters, at least one rating dimension). Evidence-backed reviews earn the referrer 2 months instead of 1.
- **Scaling**: At scale, may shift to "refer 3 active users → lifetime Premium." This creates brand ambassadors.

### Engagement Loops

| Loop | Trigger | Action | Reward | Frequency |
|---|---|---|---|---|
| **Score alert** | Firm score changes >5 points | User receives email/push notification | Information value (know before others) | As needed (weekly for volatile firms) |
| **New review on watched firm** | User follows a firm | User receives notification | Stay informed | As posted |
| **Monthly digest** | 1st of month | Email with top score changes, new firms rated, industry news | Information value + community connection | Monthly |
| **Contribution prompt** | User views firm they've traded with but hasn't reviewed | Contextual prompt: "You viewed [Firm] 3 times. Have you traded with them?" | Reputation points + helping the community | Max 1x per firm per user |

---

## 8. Growth Metrics Framework (Data Analyst)

### AARRR Metrics

| Stage | Metric | Definition | Benchmark | Target (Month 6) | Target (Month 12) |
|---|---|---|---|---|---|
| **Awareness** | Monthly unique visitors | Unique visitors to propverify.com | — | 30,000 | 100,000 |
| **Acquisition** | Registration rate | Visitors who create an account / total visitors | 5-10% (review sites) | 7% | 10% |
| **Activation** | Activation rate | Registered users who search 2+ firms OR submit 1 review within 7 days | 30-40% (freemium) | 35% | 40% |
| **Retention** | M1 retention | Users active (any visit) 30 days after signup | 20-30% (review sites) | 25% | 30% |
| **Revenue** | Premium conversion rate | Activated users who subscribe to Premium | 3-5% (freemium) | 3% | 5% |
| **Referral** | Viral coefficient | Average referrals per user × conversion rate | 0.1-0.3 (typical) | 0.15 | 0.25 |

### Leading Indicators

| Indicator | What It Predicts | How to Measure |
|---|---|---|
| Reviews submitted per week | Future score quality and SEO content density | Database count |
| Firm profile page views per session | Activation likelihood | Analytics |
| Discord server growth rate | Community flywheel health | Discord metrics |
| "[Firm] review" search ranking position | Future organic traffic | SEO tool (Ahrefs/SEMrush) |
| Firm badge inquiry rate | Future B2B revenue | CRM tracking |

### Experiment Backlog

| # | Hypothesis | Method | Sample | Duration | Primary Metric | Decision |
|---|---|---|---|---|---|---|
| 1 | Showing "X traders used PropVerify this week" on firm pages increases signup rate by 15%+ | A/B test | 5,000 visitors per variant | 2 weeks | Registration rate | If >10% lift, ship permanently |
| 2 | Requiring email-only signup (no password) increases registration by 20%+ vs. email+password | A/B test | 3,000 visitors per variant | 2 weeks | Registration rate | If >15% lift, ship. Monitor activation. |
| 3 | Sending a "firm score changed" email to users who viewed a firm drives >10% click-through | Email experiment | 1,000 recipients | 1 send | CTR + return visit rate | If >8% CTR, build automated system |
| 4 | Discord bot queries drive more referred signups than direct Discord links | Channel comparison | 30 days of data | 30 days | Referral signups by source | Invest in higher-performing channel |
| 5 | Premium trial (7-day free) vs. gated feature (locked comparison table) as conversion trigger | A/B test | 2,000 activated users per variant | 4 weeks | Premium conversion rate | Ship higher-converting approach |

---

## 9. Marketing Compliance (Legal Advisor)

### What PropVerify CAN Say
- "Data-driven prop firm ratings based on community-verified evidence"
- "See payout data before you buy a challenge"
- "340 verified payout reports for [Firm]"
- "Compare prop firms side by side"

### What PropVerify CANNOT Say
- "We guarantee this firm will pay you" (no guarantees about third-party behavior)
- "This firm is a scam" (defamation risk — present data, let users draw conclusions)
- "Invest in PropVerify" or "earn money with PropVerify" (securities/investment language)
- "The only reliable source" (unsubstantiated superiority claims without evidence)

### Required Disclosures on Marketing Materials
- Affiliate relationships (if any) clearly marked
- "Scores based on community-submitted data. PropVerify does not guarantee accuracy."
- "Not financial advice. Do your own research."

---

## 10. Growth Risks

| Risk | Likelihood | Impact | Mitigation |
|---|---|---|---|
| SEO competition from established affiliate sites | High | Medium | Better content quality + structured data advantage. Affiliate sites have a conflict-of-interest vulnerability PropVerify can highlight. |
| Prop firms refuse to engage (no badge revenue) | Medium | Medium | PropVerify works without firm cooperation. Community data is the foundation. Firm badges are upside, not dependency. |
| Cold start problem (not enough data for scores to be meaningful) | High | High | Seed with historical data. Focus on 20-30 top firms first. Recruit 100 beta contributors before public launch. |
| Trader fatigue (too many "review" sites already) | Medium | Medium | Differentiate through verification and neutrality. Don't look like another affiliate blog. |
| Community management at scale becomes expensive | Medium | Low | Build moderation tooling early. Invest in community-based moderation (reputation system). |
