# Phase 4: Growth & Adoption Strategy

**Author**: Growth & Community Lead
**Status**: v1.0
**Dependencies**: Phase 1 (Vision), Phase 2 (Verification & Incentive Design), Phase 3 (Legal & Risk Assessment)

---

## Table of Contents

1. [Go-to-Market Strategy](#1-go-to-market-strategy)
2. [Community Building Plan](#2-community-building-plan)
3. [Trust-Building Roadmap](#3-trust-building-roadmap)
4. [Referral & Engagement Mechanics](#4-referral--engagement-mechanics)
5. [Growth Metrics Framework (AARRR)](#5-growth-metrics-framework-aarrr)
6. [Experiment Backlog](#6-experiment-backlog)
7. [Marketing Compliance Guidelines](#7-marketing-compliance-guidelines)
8. [Budget Allocation](#8-budget-allocation)

---

## 1. Go-to-Market Strategy

### 1.1 Target Audience Recap

| Segment | % of Users | Behavior | Value to PropVerify | CAC Tolerance |
|---|---|---|---|---|
| **Evaluators — Newcomers (Jessica)** | ~50% | Researching first challenge, one-time use | SEO traffic, B2B audience metric | $0 (organic only) |
| **Evaluators — Burned Veterans (Kofi)** | ~20% | Lost money, deeply skeptical, wants proof | Cold start data contributors, trust ambassadors | $5-15 (contributor recruitment) |
| **Monitors — Scaling Pros (Marcus)** | ~30% | Multi-account, needs ongoing intelligence | Subscription revenue, API data flywheel | $20-60 (LTV justifies) |

**Critical constraint**: 98% churn in 6 months. Growth strategy must capture value in months 1-2 of a trader's lifecycle. This means:
- Activation must happen in the first session (rule comparison delivers instant value)
- Conversion to paid must happen within 30 days of signup (before Evaluators churn)
- Data contribution incentives must trigger immediately (before engagement decays)

### 1.2 Channel Strategy

| Channel | Audience Fit | CAC Estimate | Scalability | Priority | Timeline |
|---|---|---|---|---|---|
| **SEO (comparison content)** | Jessica (HIGH) | $2-5 | High | P0 | Pre-launch → ongoing |
| **Trading communities (Reddit/Discord/Telegram)** | Kofi (HIGH), Marcus (MED) | $5-15 | Medium | P0 | Pre-launch → ongoing |
| **YouTube partnerships (mid-tier creators)** | Jessica (HIGH), Kofi (MED) | $8-20 | Medium-High | P1 | Launch → ongoing |
| **X/Twitter organic** | Kofi (HIGH), Marcus (MED) | $0-3 | Medium | P1 | Pre-launch → ongoing |
| **Google Ads (branded + comparison)** | Jessica (HIGH) | $15-40 | High | P2 | Month 3+ |
| **Prop firm partnership co-marketing** | All | $0-5 | Low-Medium | P2 | Month 6+ (Day Two) |
| **TikTok/Shorts (educational)** | Jessica (HIGH) | $3-10 | High but low-intent | P3 | Month 6+ |
| **Paid Meta/Instagram** | Low fit | $25-60 | High but poor targeting | AVOID | — |
| **Affiliate networks** | TRAP | N/A | N/A | REJECT | — |

**Channels explicitly rejected:**
- **Affiliate networks**: Contradicts core positioning. PropVerify exists because affiliate-driven reviews are compromised. Cannot participate in the same system.
- **Paid Meta/Instagram**: Prop firm traders are not identifiable through interest-based targeting on Meta. High CAC, low conversion. Save budget.
- **Programmatic display**: Same targeting problem as Meta. Prop firm audience is too niche for programmatic.

### 1.3 Channel Deep-Dives

#### SEO — Primary Acquisition Channel (P0)

**Why**: 70% of PropVerify's target users (Evaluators) start their prop firm research with a Google search. Queries like "best prop firm 2026," "FTMO vs MyFundedFX," and "[firm name] review" have high commercial intent and significant volume. PropFirmMatch dominates current rankings with 6,000+ reviews. PropVerify's structured data (standardized rule comparisons) is inherently more SEO-valuable than unstructured reviews.

**How**:
- Pre-launch: Publish 20 "Firm X Rules Explained" pages covering the top 20 firms. Each page normalizes trailing drawdown, profit split, scaling plan, payout terms into a standardized format. Target long-tail queries.
- Launch: Publish head-to-head comparison pages ("FTMO vs Funded Next: Rules Compared") for the top 50 firm pairs by search volume. These pages auto-generate from the rule engine database.
- Months 1-6: Expand to 200+ firm profiles. Publish educational content: "What is trailing drawdown and why it matters," "How to read prop firm payout terms." Target informational queries that feed the comparison funnel.
- Months 6-12: Add "Verified Payout Data" structured data markup. Target "is [firm] legit" queries with data-backed answers.

**Metrics**: Organic traffic, ranking positions for target keywords, click-through rate from SERP, organic signup rate.

**Risks**: Google algorithm changes; PropFirmMatch's existing domain authority (DA 40+) vs. PropVerify's new domain (DA 0). Realistically, PropVerify won't outrank PropFirmMatch on head terms for 6-12 months. Long-tail and comparison queries are the initial wedge.

**Budget**: $0-2K/month (writing tools, technical SEO audit). Most SEO value comes from the rule engine data itself, not content marketing spend.

**Competitive note on PropFirmMatch**: They have the SEO advantage today but their content is unstructured reviews. PropVerify's structured data (table comparisons, rule normalization, drawdown calculators) produces inherently richer search results (featured snippets, comparison carousels). This is PropVerify's SEO moat.

#### Trading Communities — Cold Start and Trust Channel (P0)

**Why**: Kofi and Marcus already spend time in Reddit (r/FundedTrading, r/proptrading — combined ~50K members), Discord servers (individual firm servers + independent trading communities), and Telegram groups (especially in Nigerian and Indian trading communities). These are the people who have payout data and strong opinions. They are also the most skeptical audience — if they validate PropVerify, others will follow.

**How**:
- Pre-launch (cold start campaign): Identify 50 active contributors across top 10 trading communities. Recruit as founding data contributors. Not paid shills — genuine traders who have data and want to see a verification platform succeed.
- Soft-launch outreach: "We're building a payout verification tool. We need 600 verified payouts from real traders. Submit your data, get Verified Contributor status (permanent badge), and early access." Direct, no hype.
- Ongoing: Weekly participation in community discussions. Share data insights (anonymized): "This week, X% of payout reports for [firm] showed delays >7 days." Provide value before asking for anything.

**Metrics**: Community mentions (organic), inbound DMs, payout data submissions by channel, sentiment tracking.

**Risks**: Community backlash if perceived as astroturfing. Moderator bans if posts look like advertising. Firm-affiliated community managers blocking PropVerify mentions.

**Budget**: $8-12K during cold start (contributor recruitment, micro-incentives). $1-3K/month ongoing (community manager time).

**Critical rule**: Never post "check out PropVerify" links. Always provide value in the comment/post itself. Link only when directly relevant. Community-led growth requires genuine participation, not distribution.

#### YouTube Partnerships — Reach and Credibility Channel (P1)

**Why**: YouTube is the primary content platform for prop firm education. Creators like The Trading Geek, Mack (100K-500K subscribers), and dozens of mid-tier creators (20K-100K) produce weekly prop firm content. Their audiences are exactly Jessica and Kofi. A 60-second mention from a trusted creator converts better than any ad.

**How**:
- Identify 10-15 mid-tier trading YouTubers (50K-200K subscribers) who have demonstrated track records (actual funded accounts, not just education). These creators have credibility but are not yet so large that they are locked into affiliate deals.
- Offer: Free PropVerify Pro access + early data access + co-branded content. NOT affiliate commissions. Explicitly: "We don't pay per signup. We're offering you access to data your audience wants."
- Content format: "I compared [Firm A] vs [Firm B] rules using PropVerify" — natural integration into existing content format.
- Month 3+: Explore dedicated PropVerify data videos (creator uses PropVerify data to analyze a firm's payout history).

**Metrics**: Referral traffic from YouTube, signup conversion by creator, cost per signup by creator.

**Risks**: Creators accustomed to affiliate deals ($50-200/referral) may not be interested in non-monetary partnerships. Mitigation: The value proposition is differentiated data content, not commission. Creators who align with PropVerify's mission will self-select — these are the right partners.

**FTC requirement**: All YouTube partnerships require FTC disclosure. Creator must include "PropVerify provided me free access to their platform" in video description AND verbal mention. (See Section 7 for full compliance guidelines.)

**Budget**: $3-5K/month (creator relationship management, co-branded content, swag).

#### X/Twitter Organic — Thought Leadership and Rapid Response (P1)

**Why**: X/Twitter is where prop firm news breaks in real time. When a firm freezes payouts, changes rules overnight, or collapses, X is where the conversation happens. PropVerify's data can make it the authoritative voice in these moments.

**How**:
- Pre-launch: Build a presence by sharing industry analysis. "We analyzed the trailing drawdown rules of 20 prop firms. Here's what we found." Thread format with data visualizations.
- Launch: Real-time response to industry events. When a firm makes a rule change, PropVerify tweets the before/after comparison within hours. This is the "stealth change detection" killer feature applied to social content.
- Ongoing: Weekly data threads. "This week's payout report data across 20 firms." Establish PropVerify as the data source for the industry.

**Metrics**: Follower growth, engagement rate, referral traffic, mention volume.

**Budget**: $0-1K/month (design tools for data visualizations).

### 1.4 Pre-Launch Strategy (Months -3 to 0)

**Goal**: 600 verified payouts across top 20 firms + 2,000 waitlist signups + SEO foundation

| Week | Activity | Goal | Budget |
|---|---|---|---|
| -12 to -8 | Landing page live. "PropVerify is coming" with email capture. Publish first 5 firm rule analysis pages. Begin community reconnaissance (join and observe, don't post). | 200 waitlist signups | $500 |
| -8 to -4 | Cold start recruitment begins. Identify 50 target contributors across communities. Direct outreach: "We need your payout data." Publish 10 more firm rule pages. First X/Twitter data thread. | 150 payout submissions, 500 waitlist | $8-12K (contributor recruitment) |
| -4 to -2 | Accelerate submissions. YouTube creator outreach begins (relationship building, not launch promotion). Publish comparison pages (top 20 firm pairs). SEO indexing and link building. | 300 more payout submissions (450+ cumulative), 1,200 waitlist | $5-8K |
| -2 to 0 | Final push to 600 payouts. Beta access for top 50 contributors and 5 YouTube creators. Bug fixes. Collect testimonials. Prepare launch content. | 600+ payouts, 2,000+ waitlist, 5 creator relationships | $3-5K |
| **Total Pre-Launch** | | | **$17-26K** (growth budget, excludes legal) |

**Cold start distribution enforcement**: Of the 600 target payouts, require a minimum of 20 per firm across the top 20 firms. Track in real-time via Cold Start dashboard. If Firm X is lagging, run targeted outreach in that firm's Discord/Telegram community. Budget $200-500/firm for targeted recruitment if organic is insufficient.

### 1.5 Day One Launch Strategy (Months 0-1)

**Product**: Rule comparison engine (no firm cooperation needed). Free access with account creation.

**Launch sequence**:

1. **Week 0**: Email waitlist (2,000+). "PropVerify is live. Compare prop firm rules side-by-side." Include 3 comparison examples (e.g., FTMO vs Funded Next trailing drawdown differences).

2. **Week 0-1**: YouTube creator videos go live (5 creators, staggered across 2 weeks). Each creator gets a unique comparison angle relevant to their audience.

3. **Week 0-2**: Community announcements in 10+ trading communities (Reddit, Discord, Telegram). Format: "We built this thing. Here's the data. Feedback welcome." NOT "Launch announcement!" — understated, data-first.

4. **Week 1-2**: X/Twitter thread: "We analyzed the rules of 50+ prop firms. Here are the 5 biggest hidden rule differences most traders miss." Data-first content that demonstrates the product's value.

5. **Week 2-4**: Monitor activation metrics. Is Jessica finding the comparison tool? Is Kofi submitting payout data? Is Marcus exploring monitoring features? Adjust messaging based on which persona is under-activated.

**Day One targets**:
- 5,000 signups in Month 1
- 1,000 WAU (weekly active users) by end of Month 1
- 100 additional payout submissions from organic users
- 3 firm rule comparisons per average session

### 1.6 Day Two Launch Strategy (Months 6-12)

**Product**: Verified payout tracking + monitoring dashboard. Subscription tiers unlock.

**Prerequisites** (must be true before Day Two launch):
- 1,000+ verified payouts across 20+ firms
- At least 5 firms in Phase B or C of trust scoring (20+ Tier 2+ reports)
- Monitoring dashboard functional and tested with beta users (top 50 Marcus-type traders)
- DPIA complete for bank statement processing
- Subscription payment infrastructure live and tested

**Day Two launch sequence**:

1. **Month 6**: Soft launch to existing Verified Contributors and Pro users. "You've been contributing data. Now see what the aggregate looks like." Early access to trust scores and monitoring dashboard.

2. **Month 7**: Public launch of payout tracking. X/Twitter data release: "We've analyzed [X] verified payouts across [Y] firms. Here's the industry's first data-backed prop firm reliability ranking." This is the PR moment.

3. **Month 7-8**: YouTube creator deep-dives. "I checked my firm's PropVerify trust score. Here's what the data says." Authenticity-driven content.

4. **Month 8-12**: B2B outreach begins. "X traders already check your PropVerify profile before buying a challenge. Here's what they see." Firm analytics dashboard as lead product. Verification badges for firms that want to proactively demonstrate legitimacy.

### 1.7 Post-Launch Scaling Sequence (Months 12+)

| Phase | Months | Focus | Trigger |
|---|---|---|---|
| **Consolidate** | 12-18 | SEO dominance on comparison queries. Community depth. Retention optimization for Marcus segment. | 25K+ MAU, 3,000+ verified payouts |
| **Expand channels** | 18-24 | Google Ads on proven queries. TikTok/Shorts for awareness. Explore podcast sponsorships in trading niche. | CAC payback < 6 months, LTV:CAC > 3x |
| **Geographic depth** | 18-30 | Localized content for Nigeria, India. Partnerships with local trading communities and payment providers. | 30%+ traffic from emerging markets |
| **Adjacent markets** | 24-36 | Signal provider verification. Retail brokerage comparison. Trading education reviews. | Core market penetration > 5% SAM |

---

## 2. Community Building Plan

### 2.1 Platform Selection

| Platform | Audience Match | PropVerify Use | Priority |
|---|---|---|---|
| **Discord** | HIGH — traders already use Discord for community | Primary community hub: data discussions, contributor coordination, beta testing | P0 |
| **X/Twitter** | HIGH — real-time industry discussion | Broadcast: data insights, industry news, rapid response | P0 |
| **Reddit** | MEDIUM-HIGH — r/FundedTrading, r/proptrading | Distribution: long-form analysis, comparisons, community engagement | P1 |
| **Telegram** | HIGH for emerging markets (Nigeria, India) | Secondary hub: localized communities for emerging market traders | P1 |
| **YouTube** | HIGH for reach | Distribution: partner content, data explainers | P1 |
| **TikTok** | MEDIUM — awareness only | Awareness: short-form educational clips | P3 |

**Primary community: Discord**

Rationale: Prop firm traders already organize in Discord. The platform supports structured channels, role-based access, bot automation, and community moderation. Traders are comfortable with Discord and associate it with trading communities.

Discord will NOT be the marketing channel — it is the product community. People come for data, stay for discussion, contribute because of status.

### 2.2 Discord Community Architecture

```
# PropVerify Discord Server

## Public Channels
- #announcements (read-only, verified team)
- #firm-comparisons (discuss rule differences)
- #payout-reports (share and discuss payout experiences)
- #industry-news (real-time discussion of firm changes)
- #new-members (introductions, questions)

## Verified Contributor Channels (Verified Contributor badge required)
- #verified-data-discussion (discuss aggregate trends)
- #contributor-coordination (help fill data gaps for under-covered firms)
- #beta-testing (early access to new features)

## Firm-Specific Channels (top 20 firms)
- #ftmo, #funded-next, #myfundedfx, etc.
- Bot auto-posts when rule changes detected

## Regional Channels
- #nigeria-traders
- #india-traders
- #sea-traders

## Moderation
- #mod-log (public transparency on moderation actions)
- @Moderator role with clear enforcement guidelines
```

### 2.3 Content Strategy

| Content Type | Platform | Cadence | Persona Target | Purpose |
|---|---|---|---|---|
| **Firm rule analysis** ("FTMO trailing drawdown explained") | Blog/SEO | 3-5/week (pre-launch), 2-3/week (ongoing) | Jessica | Acquisition (SEO) |
| **Head-to-head comparisons** | Blog/SEO | 2-3/week | Jessica | Acquisition (SEO) |
| **Weekly data digest** ("This week in prop firm data") | X/Twitter thread + Discord | Weekly (Friday) | Kofi, Marcus | Retention, trust |
| **Rule change alerts** | X/Twitter + Discord bot | Real-time | Kofi, Marcus | Retention, differentiation |
| **Payout trend reports** (Day Two) | Blog + X/Twitter | Monthly | All | Trust, B2B leverage |
| **"How to read prop firm rules" educational** | YouTube (partner) + Blog | 2/month | Jessica | Acquisition |
| **Industry incident analysis** ("What happened when Firm X froze payouts") | Blog + X/Twitter | As events occur | Kofi | Trust, authority |
| **Quarterly transparency report** | Blog | Quarterly | All + B2B | Trust, regulatory |

### 2.4 Community Flywheel

```
Trader has a question about firm rules
  → Searches Google → Finds PropVerify comparison page (SEO)
  → Creates account to see full comparison (Activation)
  → Joins Discord to discuss with other traders (Community)
  → Sees Verified Contributor badges → Wants one (Status motivation)
  → Submits own payout data to earn badge (Data contribution)
  → Contributed data improves aggregate scores (Data flywheel)
  → Better data attracts more traders searching Google (SEO reinforcement)
  → Repeat
```

**Flywheel dependencies**: The flywheel doesn't spin without the initial SEO acquisition feeding community growth. SEO is the engine; community is the flywheel; data contributions are the output that feeds back into SEO (richer data = richer pages = better rankings).

**Flywheel failure mode**: If the Evaluator-to-Contributor conversion is <2%, the flywheel stalls. Mitigation: Verified Contributor status must be prominently displayed and socially desirable within the community. "VC" badge next to username in Discord and on all PropVerify reviews.

### 2.5 Moderation Approach

**Principles**:
1. **Transparency over censorship**: All moderation actions logged in public #mod-log channel with reason.
2. **Data over opinion**: Encourage factual claims with evidence. Flag unsubstantiated claims as "unverified."
3. **Zero tolerance for paid shilling**: Firm-sponsored positive posts without disclosure result in permanent ban. Detection via posting pattern analysis (single-firm positive posts from new accounts).
4. **Right of reply**: Firms can claim a "Firm Representative" role (verified) and respond to criticism in their firm-specific channel. Their responses are labeled.

**Firm-sponsored manipulation detection**:
- New accounts (<7 days) posting exclusively positive content about a single firm: flag for review.
- Burst of positive posts about one firm within 48 hours: auto-flag.
- Accounts that only engage in firm-specific channels and never in general discussion: suspicion marker.
- Cross-reference Discord accounts with PropVerify accounts for consistency.

**Moderation staffing**:
- Pre-launch through Month 3: Founder + 1 volunteer moderator from founding contributors
- Month 3-12: 2 volunteer moderators + automated bot flags
- Month 12+: 1 paid community manager + volunteer moderator team

### 2.6 Crisis Management

**Scenario: High-rated firm collapses or freezes payouts**

This is the defining test of PropVerify's credibility. It will happen — prop firm failures are a regular occurrence.

**Playbook**:

1. **Hour 0-4**: Detect event (monitoring dashboard, community reports, X/Twitter). Verify with multiple independent sources.

2. **Hour 4-12**: Publish factual timeline on PropVerify blog and X/Twitter. "Here's what we know about [Firm X]'s payout freeze. Here's what the data showed before and after." Include PropVerify's trust score history for the firm. If the score was high before the event, acknowledge it transparently: "Our trust score for [Firm X] was [Y] based on [Z] verified payouts. Here's what the data showed, and here's what it didn't capture."

3. **Hour 12-48**: Community Q&A in Discord. Pin resources for affected traders. If PropVerify data missed warning signs, publish a post-mortem: "What we learned and what we're changing."

4. **Week 1-2**: Update methodology if the failure revealed a gap. Publish the change with rationale.

**Key principle**: Never spin. If PropVerify's score missed the signal, say so. Credibility comes from accountability, not infallibility. The competitor response to a crisis will be silence or spin — PropVerify's response is radical transparency. This is the competitive moat.

**Scenario: PropVerify itself is accused of bias or manipulation**

**Playbook**:
1. Acknowledge the accusation publicly.
2. Publish relevant data: B2B correlation metrics from the quarterly transparency report. Trust score audit logs.
3. If the accusation has merit, fix the issue and publish the fix.
4. If baseless, present evidence and move on. Do not engage in extended defense — the data speaks.

---

## 3. Trust-Building Roadmap

### 3.1 Sequenced Trust Signals

| Phase | Timeline | Trust Signal | Implementation | Target Audience |
|---|---|---|---|---|
| **Pre-Launch** | Months -3 to 0 | Transparent methodology | Publish trust score methodology on landing page before product exists | Kofi, Marcus |
| **Pre-Launch** | Months -3 to 0 | Founding contributor endorsements | 10-20 respected community members publicly back the project | Kofi |
| **Pre-Launch** | Months -3 to 0 | No-affiliate pledge | Permanent page: "PropVerify does not accept affiliate commissions. Here's why." | All |
| **Day One** | Months 0-3 | Data accuracy demonstrations | Side-by-side comparison: PropVerify's normalized rules vs. firm's actual terms page. Users can verify independently. | Jessica, Kofi |
| **Day One** | Months 0-3 | Rule change alerts prove monitoring value | Tweet/Discord alert when a firm silently changes rules. Community validates. | Kofi, Marcus |
| **Day One** | Months 0-3 | B2B disclosure page live | Permanent footer link: "How PropVerify makes money" with full B2B client list | All |
| **Day Two** | Months 6-9 | First quarterly transparency report | Publish: B2B client list, B2B-trust score correlation (should be ~0), moderation stats, data coverage | All, B2B |
| **Day Two** | Months 6-9 | Confidence intervals on all scores | Every trust score shows statistical confidence. "This score is based on X verified payouts." | Marcus, Kofi |
| **Day Two** | Months 9-12 | 1,000+ verified payouts milestone | Public announcement with aggregate statistics. "Here's what 1,000 verified payouts tell us about the industry." | All |
| **Scale** | Months 12-18 | External methodology review | Invite an independent statistician/academic to review and publicly comment on the trust score methodology | Institutional |
| **Scale** | Months 18-24 | Industry report publication | Annual "State of the Prop Firm Industry" report based on PropVerify data. Media coverage. | Institutional, B2B |
| **Scale** | Months 24+ | Regulatory engagement | Proactive outreach to FCA/CFTC. "Here's the data we've collected. We're a resource, not a threat." | Regulatory |

### 3.2 Social Proof Mechanisms

| Mechanism | When | How |
|---|---|---|
| **Verified Contributor count** | Day One | "X verified traders have submitted payout data" — live counter on homepage |
| **Firm coverage map** | Day One | Visual showing which firms have verified data and how much. Transparency about what PropVerify doesn't yet know. |
| **User testimonials (text)** | Month 1+ | Curated quotes from founding contributors. Must be genuine, sourced with permission. |
| **YouTube creator mentions** | Month 1+ | Tracked and displayed: "Featured by [Creator] — [video title]" |
| **Media mentions** | Month 6+ | As earned. No paid placements. |
| **Aggregate statistics** | Day Two+ | "PropVerify has verified $X in prop firm payouts across Y firms" — updated in real time |
| **Firm response rate** | Day Two+ | "X% of firms have claimed their PropVerify profile" — signals industry adoption |

### 3.3 Transparency Initiatives

**Already decided (Phases 1-3)**:
- B2B disclosure page (permanent footer link)
- Quarterly transparency report (B2B correlation, moderation stats, data coverage)
- Published trust score methodology with version history
- Confidence intervals on all scores

**Additional recommendations**:

1. **Open data commitment**: Publish anonymized aggregate payout data quarterly. Researchers and journalists can use PropVerify data for independent analysis. This builds institutional credibility and creates external validators.

2. **Correction log**: Public page listing every factual correction PropVerify has made, with date, original content, corrected content, and reason. "PropVerify incorrectly listed [Firm X]'s profit split as 80/20. It is 85/15. Corrected [date]." This signals that accuracy matters more than appearance.

3. **Right of reply**: Every firm profile includes a "Firm Response" section where verified firm representatives can respond to data points. Unedited by PropVerify. Clearly labeled as firm's statement.

### 3.4 Institutional Credibility Building

| Timeline | Action | Purpose |
|---|---|---|
| Month 0-6 | Advisory board: recruit 2-3 respected prop firm traders (not firms) as public advisors | Community credibility |
| Month 6-12 | Academic partnership: connect with a fintech researcher to co-publish a study on prop firm payout patterns | Institutional credibility |
| Month 12-18 | Industry conference presence: present PropVerify data at a trading/fintech conference | Industry credibility |
| Month 18-24 | Media relationships: offer PropVerify data as a source for fintech journalists covering the prop firm industry | Media credibility |
| Month 24+ | Regulatory dialogue: share aggregate data with regulators considering prop firm oversight | Regulatory credibility |

---

## 4. Referral & Engagement Mechanics

### 4.1 Referral Program Design

**Core mechanic**: "Invite a trader, both get extended access."

| Referrer Action | Referrer Reward | Referee Reward |
|---|---|---|
| Invites a trader who signs up | 7 days Pro access | 7 days Pro access |
| Referred trader submits a verified payout | +30 days Pro access | Verified Contributor badge |
| 3 successful referrals (all submitted data) | 1 month Elite access | — |

**Why not monetary rewards**: Monetary referral rewards in financial information products create perverse incentives. Users would recruit low-quality signups to earn rewards, polluting the user base. Access-based rewards self-select for users who actually want the product.

**Why not permanent free tiers**: Referral rewards are time-limited (7-30 days) to preserve subscription revenue integrity. Permanent free access from referrals would undermine the paid tier.

**Gaming analysis**:

| Gaming Vector | Risk | Mitigation |
|---|---|---|
| Self-referral (multiple accounts) | MEDIUM | Email verification + device fingerprinting. Same device = same user. |
| Referral farms (fake signups) | LOW-MEDIUM | Reward only triggers on payout data submission (high-friction gate). Fake signups don't submit data. |
| Incentivized referrals via external platforms | LOW | ToS prohibits selling/trading referral links. Monitor for bulk referral patterns. |
| Referral link spam (subreddits, Telegram) | MEDIUM | Rate limit: max 20 referrals per 30-day period per user. More than that triggers manual review. |

**Legal constraints** (from Phase 3):
- CAN-SPAM: Referral emails must include unsubscribe mechanism and PropVerify's physical address
- State consumer protection: Referral rewards must be clearly described and delivered as promised
- Anti-spam: Users cannot be auto-enrolled in referral communications
- FTC: Any material reward must be disclosed if referrer posts about PropVerify publicly

### 4.2 Engagement Loops

#### Daily Engagement (Marcus — Monitoring segment)

```
Marcus checks PropVerify dashboard (daily habit)
  → Sees firm risk alert or rule change notification (value delivered)
  → Reviews new payout data for his firms (staying informed)
  → Submits his own monthly payout report (contribution)
  → Checks his Verified Contributor status and contribution count (status)
  → Repeat
```

**Trigger mechanism**: Email/push notification for rule changes or risk alerts on firms in Marcus's watchlist. Must be genuinely useful, not engagement-farming. Max 2 notifications per week unless a material event occurs.

#### Weekly Engagement (Kofi — Burned Veteran segment)

```
Kofi receives weekly data digest email (Friday)
  → Opens to see payout trends for firms he's considering (value)
  → Clicks through to compare 2 firms on PropVerify (activation)
  → Sees community discussion about a firm he was considering (social validation)
  → Submits his own payout experience from a previous firm (contribution)
  → Repeat weekly until he makes a firm decision (then churns or converts to Marcus)
```

**Trigger mechanism**: Weekly digest email with personalized firm comparisons based on browsing history. Unsubscribe-friendly. Content must be dense enough to justify opening.

#### One-Time Engagement (Jessica — Newcomer segment)

```
Jessica lands on a comparison page (Google search)
  → Uses the comparison tool to evaluate 3-5 firms (activation)
  → Creates an account to save comparisons (conversion)
  → Receives a "Getting Started with Prop Firms" email sequence (3 emails over 7 days)
  → Makes a firm decision and buys a challenge (churns from PropVerify)
  → Returns if she fails and needs to evaluate again (re-acquisition)
```

**Trigger mechanism**: Exit-intent prompt: "Save this comparison to your account." Email sequence: educational, not salesy. If Jessica doesn't convert to Kofi or Marcus within 30 days, she's gone. Accept this — don't spam.

### 4.3 Retention Mechanics by Persona

| Persona | Retention Mechanic | Expected Retention | Revenue Relevance |
|---|---|---|---|
| **Jessica** | SEO re-acquisition when she evaluates again | 5-10% 90-day return rate | None (free tier) |
| **Kofi** | Weekly digest + community participation + Verified Contributor status | 15-25% 90-day retention | Low (some Pro conversion) |
| **Marcus** | Monitoring dashboard + alerts + ongoing data contribution + API auto-sync | 50-70% 90-day retention | HIGH (Elite subscription) |

**Key insight**: Retention strategy should NOT try to retain Evaluators beyond their natural lifecycle. Attempting to retain Jessica after she's made her firm choice wastes resources and annoys her. Focus retention investment entirely on the Marcus segment (30% of users, nearly all subscription revenue).

---

## 5. Growth Metrics Framework (AARRR)

### 5.1 Awareness

| Metric | Definition | Data Source | Benchmark | M1 | M3 | M6 | M12 |
|---|---|---|---|---|---|---|---|
| **Organic impressions** | Google Search Console impressions for target keywords | GSC | New site: 10K-50K | 15K | 100K | 500K | 2M |
| **Brand search volume** | Monthly Google searches for "PropVerify" | GSC / Google Trends | New brand: 0 | 50 | 300 | 1,500 | 5,000 |
| **Social reach** | Total impressions across X/Twitter, YouTube mentions | Platform analytics | — | 50K | 200K | 800K | 3M |
| **Community size** | Discord member count | Discord analytics | Trading Discord avg: 500-5K | 200 | 800 | 2,500 | 8,000 |

### 5.2 Acquisition

| Metric | Definition | Data Source | Benchmark | M1 | M3 | M6 | M12 |
|---|---|---|---|---|---|---|---|
| **Signups** | New accounts created | Internal DB | — | 5,000 | 15,000 | 35,000 | 80,000 |
| **Blended CAC** | Total growth spend / total signups | Finance | Fintech avg: $15-40 | $5 | $4 | $5 | $6 |
| **Organic %** | Signups from organic channels (SEO, direct, community) | Attribution | Target: >70% | 80% | 75% | 70% | 65% |
| **Channel distribution** | Signups by channel | Attribution | — | SEO 40%, Community 30%, YouTube 20%, Other 10% | — | — | — |

### 5.3 Activation

| Metric | Definition | Data Source | Benchmark | M1 | M3 | M6 | M12 |
|---|---|---|---|---|---|---|---|
| **Comparison completed** | User completes at least 1 firm comparison | Event tracking | — | 60% | 65% | 70% | 70% |
| **Account created from comparison** | User signs up after using comparison tool | Event tracking | SaaS avg: 20-30% | 25% | 30% | 30% | 30% |
| **Time to first comparison** | Median time from landing to first comparison | Event tracking | Target: <60 seconds | 90s | 60s | 45s | 45s |
| **Verified Contributor conversion** | % of signups who submit payout data | Event tracking | Target: 3-5% | 2% | 3% | 4% | 5% |

### 5.4 Retention

| Metric | Definition | Data Source | Benchmark | M1 | M3 | M6 | M12 |
|---|---|---|---|---|---|---|---|
| **D7 retention (all)** | % of signups active 7 days after signup | Event tracking | SaaS avg: 15-25% | 15% | 18% | 20% | 22% |
| **D30 retention (all)** | % of signups active 30 days after signup | Event tracking | SaaS avg: 8-15% | 8% | 10% | 12% | 14% |
| **D30 retention (Marcus segment)** | % of Monitor signups active 30 days later | Segment tracking | Target: 40%+ | 30% | 40% | 50% | 55% |
| **WAU/MAU ratio** | Weekly to monthly active user ratio | Event tracking | Healthy: 25-40% | 20% | 25% | 30% | 35% |

### 5.5 Revenue

| Metric | Definition | Data Source | Benchmark | M1 | M3 | M6 | M12 |
|---|---|---|---|---|---|---|---|
| **Paid conversion (all users)** | % of total signups on paid plan | Billing | Freemium avg: 2-5% | 1% | 2% | 4% | 5% |
| **Paid conversion (Monitor segment)** | % of Monitor signups on paid plan | Segment + billing | Target: 12-18% | 5% | 10% | 15% | 18% |
| **ARPU (paid users)** | Average revenue per paid user per month | Billing | — | $12 | $13 | $14 | $15 |
| **MRR** | Monthly recurring revenue | Billing | — | $600 | $4K | $20K | $60K |
| **B2B MRR** | Monthly recurring revenue from firm clients | Billing | — | $0 | $0 | $2K | $8K |
| **LTV (Pro)** | Lifetime value of Pro subscriber | Billing + churn | Target: $50-80 | — | $45 | $55 | $65 |
| **LTV (Elite)** | Lifetime value of Elite subscriber | Billing + churn | Target: $120-200 | — | $100 | $130 | $160 |

### 5.6 Referral

| Metric | Definition | Data Source | Benchmark | M1 | M3 | M6 | M12 |
|---|---|---|---|---|---|---|---|
| **Viral coefficient (k)** | Average referrals per user that convert | Referral tracking | Breakeven: k=1 | 0.05 | 0.1 | 0.15 | 0.2 |
| **Referral rate** | % of users who send at least 1 referral | Referral tracking | SaaS avg: 2-5% | 1% | 3% | 4% | 5% |
| **NPS** | Net Promoter Score (survey) | Quarterly survey | SaaS avg: 30-50 | — | 35 | 40 | 45 |
| **Organic mention volume** | Unprompted mentions of PropVerify on X/Reddit/Discord | Social listening | — | 10/week | 50/week | 200/week | 500/week |

### 5.7 Leading Indicators

| Leading Indicator | Predicts | Threshold | Action if Below |
|---|---|---|---|
| **Weekly payout submissions** | Data flywheel health | >30/week by M3 | Increase contributor recruitment spend |
| **Comparison-to-signup rate** | Product-market fit for Evaluators | >20% | Improve comparison tool UX and value prop |
| **Monitor segment D7 retention** | Subscription revenue potential | >30% | Improve monitoring dashboard value or alert quality |
| **Organic traffic growth (MoM)** | SEO strategy effectiveness | >20% MoM for M1-6 | Increase content velocity or fix technical SEO |
| **Discord DAU/MAU** | Community health | >20% | Improve community programming or content cadence |
| **B2B inbound inquiries** | B2B revenue potential | >2/month by M6 | Revisit B2B positioning or outreach strategy |

---

## 6. Experiment Backlog

### Experiment 1: Comparison Tool as Gated vs. Ungated

**Hypothesis**: Gating the full comparison tool (requiring signup to see detailed comparisons) will increase signups by 40%+ without significantly reducing traffic.

**Method**: A/B test. Control: full comparison visible without signup. Variant: basic comparison visible, detailed breakdown requires free account. 50/50 traffic split.

**Sample size**: 2,000 unique visitors per variant (4,000 total).

**Duration**: 2-3 weeks (depending on traffic).

**Decision criteria**: Implement gating if signup rate increases by >30% AND comparison page bounce rate increases by <15%. If bounce rate increases by >15%, the friction is too high for the Evaluator segment.

**Priority**: P0 (pre-launch or Week 1). Directly affects acquisition funnel.

---

### Experiment 2: Verified Contributor Badge Visibility

**Hypothesis**: Making the Verified Contributor badge more prominent (larger, colored, with payout count) will increase payout submission rate by 25%+.

**Method**: A/B test on badge display. Control: small gray badge with "Verified Contributor" text. Variant: gold badge with "Verified Contributor — X payouts verified" and a prominent position next to username.

**Sample size**: 500 active community members per variant.

**Duration**: 4 weeks.

**Decision criteria**: Implement enhanced badge if payout submission rate increases by >15% in the variant group. Monitor for fraudulent submission increase (>10% FPR increase = abort).

**Priority**: P0 (Month 1). Directly affects data flywheel.

---

### Experiment 3: Weekly Digest Content Format

**Hypothesis**: A data-heavy weekly digest (charts, firm-specific metrics) will have higher open rates and click-through rates than a narrative-style digest.

**Method**: A/B test on email format. Control: narrative email ("This week, we saw interesting trends in..."). Variant: data dashboard email (charts, tables, firm rankings update).

**Sample size**: 1,000 email subscribers per variant.

**Duration**: 4 weeks (4 email sends).

**Decision criteria**: Implement winning format if open rate differs by >5pp or click-through rate differs by >3pp.

**Priority**: P1 (Month 2). Affects retention for Kofi and Marcus.

---

### Experiment 4: YouTube Creator Content Format

**Hypothesis**: "Data walkthrough" videos (creator uses PropVerify to analyze a specific firm) will generate 2x more signups than "platform overview" videos (creator reviews PropVerify as a product).

**Method**: Paired test across 4 creators. Each creator produces both formats in consecutive weeks. Track referral signups from each video.

**Sample size**: 4 creators, 8 videos total.

**Duration**: 4 weeks.

**Decision criteria**: Invest in "data walkthrough" format if it generates >1.5x signups per view compared to "platform overview." Consider that different creators have different audiences — segment results by creator.

**Priority**: P1 (Month 2-3). Affects channel strategy for YouTube.

---

### Experiment 5: Cold Start Incentive Tiers

**Hypothesis**: Offering tiered incentives (Verified Contributor badge alone vs. badge + 30 days Pro access vs. badge + 90 days Pro access) will reveal the minimum incentive needed to hit 600 payout submissions.

**Method**: Randomized assignment of 300 cold start targets into 3 groups (100 each). Track submission rate per group.

**Sample size**: 300 targeted traders across communities.

**Duration**: 4 weeks.

**Decision criteria**: Use the minimum incentive tier that achieves >40% submission rate. If no tier exceeds 30%, the outreach methodology or targeting is the problem, not the incentive.

**Priority**: P0 (Pre-launch). Directly affects cold start success and budget.

---

### Experiment 6: Emerging Market Localization Depth

**Hypothesis**: Localizing the PropVerify interface into Pidgin English (Nigeria) and Hindi (India) will increase signup rates from those regions by 30%+ compared to English-only.

**Method**: Geotargeted A/B test. Users from Nigeria see either English or Pidgin English interface. Users from India see either English or Hindi interface.

**Sample size**: 1,000 users per variant per region (4,000 total).

**Duration**: 4-6 weeks.

**Decision criteria**: Implement localization if signup rate improves by >20% in either region. Consider localization cost ($2-5K per language) against incremental signups.

**Priority**: P2 (Month 4-6). Affects geographic expansion strategy.

---

### Experiment 7: Subscription Pricing Sensitivity

**Hypothesis**: The current $9.99/$24.99 price points may not be optimal. Testing $7.99/$19.99 (lower) and $12.99/$29.99 (higher) will reveal price elasticity.

**Method**: Randomized pricing test for new users. 3 price tiers shown to different user segments. Track conversion rate and revenue per user.

**Sample size**: 500 users per pricing variant (1,500 total).

**Duration**: 6-8 weeks (need enough time for conversion events).

**Decision criteria**: Optimize for revenue per user (not conversion rate alone). If $12.99 converts at 4% and $9.99 converts at 5%, $12.99 generates more revenue. Break-even analysis determines winner.

**Priority**: P2 (Month 3-6). Affects revenue model.

---

## 7. Marketing Compliance Guidelines

### 7.1 Language Restrictions

| Claim | Allowed? | Jurisdiction | Notes |
|---|---|---|---|
| "PropVerify is neutral" | NO | US (FTC), all | Use "data-driven" instead. "Neutral" implies no bias, which is unprovable and risky. |
| "PropVerify is independent" | NO | US (FTC), all | Use "architecturally separated" when referring to B2B/trust score isolation. |
| "The most trusted prop firm rating" | NO | US (FTC) | Superlative claims require substantiation. Cannot be proven. |
| "Trusted by X traders" | YES (with conditions) | US, UK, EU | Must be accurate and current. "X traders have used PropVerify" is safer than "trusted by." |
| "Data-driven prop firm comparison" | YES | All | Factual, verifiable description. |
| "Verified payout data from real traders" | YES (with conditions) | All | Must be true. If using this claim, must have actually verified the payouts per the published methodology. |
| "PropVerify does not accept affiliate commissions" | YES | All | Factual, verifiable. Powerful differentiator. |
| "Firm X has a trust score of Y" | YES (with conditions) | US, UK | Must include: methodology link, confidence interval, disclaimer that scores are algorithmic assessments, not endorsements. |
| "[Firm name] scam" or "[Firm name] is untrustworthy" | NO | All (especially UK/UAE) | Editorial characterizations are defamation risk. Present data only. |
| "Our data shows X% of verified payouts for [Firm] were delayed" | YES | US, UK | Factual claim backed by data. Must be accurate. |

### 7.2 Jurisdiction-Specific Rules

**United States (FTC)**:
- All advertising claims must be substantiated (FTC Act Section 5)
- Testimonials must reflect typical experience or include clear disclaimer
- Material connections must be disclosed (paid partnerships, free access)
- "Clear and conspicuous" disclosure standard — not buried in fine print
- CAN-SPAM compliance for all email marketing (physical address, unsubscribe mechanism)

**United Kingdom (ASA/CAP)**:
- Advertising must be "legal, decent, honest, and truthful" (CAP Code)
- Comparative advertising allowed but must be verifiable, factual, objective
- Financial promotions regulated by FCA — PropVerify likely NOT a financial promotion but monitor classification
- Defamation Act 2013 applies — truth is a defense but burden of proof is on PropVerify

**European Union (GDPR + UCR Directive)**:
- Cookie consent required before analytics tracking
- Right to erasure applies to all user data
- 14-day cooling-off period for online subscriptions
- Comparative advertising regulations (Directive 2006/114/EC) — must compare "like with like"

**UAE**:
- HIGH RISK jurisdiction for defamation — criminal penalties possible
- Coverage of UAE-based firms delayed pending legal opinion (Phase 3 decision)
- Do NOT include UAE firms in marketing materials or comparison content until cleared

**Nigeria/India (emerging markets)**:
- Nigeria: Consumer protection laws evolving. Data protection (NDPA 2023) requires consent for data processing. Moderate risk.
- India: DPDP Act 2023 — consent-based data processing, localization requirements under monitoring. Moderate risk.
- Both: Lower regulatory enforcement but increasing. Build compliance into the platform from the start.

### 7.3 Influencer Partnership Requirements

**FTC compliance (US — applies to all US-visible content)**:

1. **Verbal disclosure**: Creator must state the material connection in the video/post itself. "PropVerify gave me free access to their platform" or "This video includes a partnership with PropVerify."
2. **Written disclosure**: Video description must include: "This video was created in partnership with PropVerify. [Creator] received free access to PropVerify Pro."
3. **Placement**: Disclosure must be "clear and conspicuous" — before the fold, not buried at the bottom.
4. **Hashtags**: #ad or #sponsored if any form of compensation. #partner if free product access. Avoid ambiguous tags like #collab.
5. **No scripted claims**: Creators can share their genuine experience. PropVerify must NOT script specific claims about firm reliability, trust scores, or financial outcomes.

**UK ASA compliance**:
- Content identifiable as advertising must be labeled "AD" prominently
- Similar disclosure requirements to FTC but stricter on placement

**PropVerify's obligations**:
- Maintain a written partnership agreement with every creator
- Agreement must include disclosure requirements
- Monitor creator content for compliance
- Terminate partnerships with creators who fail to disclose

### 7.4 Referral Program Legal Constraints

- Referral communications (emails, messages) must comply with CAN-SPAM (US), PECR (UK), and ePrivacy Directive (EU)
- Users cannot be auto-enrolled in referral programs
- Referral rewards must be clearly described before user participates
- Anti-spam: Referral system must not enable mass unsolicited communication
- State consumer protection: rewards promised must be delivered; program terms must be clear
- No referral rewards for users under 18 (if discovered, retroactively void)

### 7.5 Advertising Restrictions for Financial Information Platforms

- PropVerify is NOT a financial services provider and must not be marketed as one
- Avoid language suggesting PropVerify provides financial advice ("we recommend," "best firm for your strategy")
- Instead use: "compare," "analyze," "view data," "make informed decisions"
- Do not guarantee outcomes ("find the perfect firm" — guaranteed outcome; "compare firms to make a more informed choice" — acceptable)
- Any display advertising must not mimic financial product advertising (no "returns," "profits," "guaranteed" language)
- If Google Ads are used, be aware of Google's financial services advertising policies — PropVerify may need to apply for verification as a financial comparison service

---

## 8. Budget Allocation

### 8.1 Budget Scenarios

#### Scenario A: $0/month (Pure Organic Bootstrap)

**What's achievable**:
- SEO content production (founder/team writes all content)
- Community participation (founder personally active in Reddit/Discord/Telegram)
- X/Twitter organic presence
- No paid acquisition, no influencer partnerships, no paid community management

**Limitations**:
- Cold start will take 2-3x longer (no budget for targeted recruitment)
- YouTube partnerships limited to goodwill (no co-branded content production)
- Community moderation is founder's time
- No A/B testing tools (use free tiers of analytics tools)

**Expected outcomes (12 months)**:
- 15K-25K total signups
- 500-1,000 verified payouts
- $10K-25K MRR
- Viable if founder is willing to dedicate 40%+ of time to growth activities

**Verdict**: Survival mode. Possible but slow. Risk of missing the competitive window.

---

#### Scenario B: $5K/month ($60K/year)

**Recommended allocation**:

| Category | Monthly | Annual | Purpose |
|---|---|---|---|
| Content production (freelance writers) | $1,500 | $18,000 | 8-10 SEO articles/month, comparison pages |
| YouTube creator partnerships | $1,500 | $18,000 | 3-5 creator relationships, co-branded content |
| Community management (part-time) | $1,000 | $12,000 | 20 hrs/week community presence + moderation |
| Tools & analytics | $500 | $6,000 | SEO tools, email platform, analytics |
| Experiments & contingency | $500 | $6,000 | A/B testing, small paid tests |
| **Total** | **$5,000** | **$60,000** | |

**What this buys**:
- Consistent content engine (SEO moat building)
- 3-5 YouTube creator relationships (primary reach channel)
- Professional community management (not founder's time)
- Basic experimentation capability

**Expected outcomes (12 months)**:
- 40K-60K total signups
- 1,500-2,500 verified payouts
- $30K-50K MRR
- Competitive position established but not dominant

**Verdict**: Lean-efficient. Recommended starting budget if raising < $500K.

---

#### Scenario C: $15K/month ($180K/year)

**Recommended allocation**:

| Category | Monthly | Annual | Purpose |
|---|---|---|---|
| Content production (team + freelance) | $3,000 | $36,000 | 15-20 articles/month, video scripts, data reports |
| YouTube creator partnerships | $3,000 | $36,000 | 8-10 creator relationships, dedicated content |
| Community management (full-time) | $3,000 | $36,000 | Full-time community manager + regional leads |
| Google Ads (Month 3+) | $3,000 | $36,000 | Branded + comparison queries |
| Tools, analytics, design | $1,500 | $18,000 | Full analytics stack, design tools, email platform |
| Experiments & emerging markets | $1,500 | $18,000 | A/B testing, localization, emerging market outreach |
| **Total** | **$15,000** | **$180,000** | |

**What this buys**:
- Dominant content engine (SEO advantage within 6 months)
- Broad creator network (10+ active YouTube partners)
- Full-time community manager with regional presence
- Paid acquisition on proven queries (Google Ads)
- Active experimentation program
- Emerging market localization begins

**Expected outcomes (12 months)**:
- 80K-120K total signups
- 3,000-5,000 verified payouts
- $60K-100K MRR
- Strong competitive position, approaching SEO parity with PropFirmMatch

**Verdict**: Recommended if raising $500K-$1.5M. Best balance of speed and efficiency.

---

#### Scenario D: $50K/month ($600K/year)

**Recommended allocation**:

| Category | Monthly | Annual | Purpose |
|---|---|---|---|
| Content production (in-house team) | $8,000 | $96,000 | Full-time content lead + freelancers, video production |
| Creator partnerships (YouTube + TikTok) | $8,000 | $96,000 | 15+ creators, sponsored content, data exclusives |
| Community (2 FTEs) | $7,000 | $84,000 | Community manager + regional lead (Nigeria/India focus) |
| Google Ads | $10,000 | $120,000 | Aggressive coverage of all comparison + brand queries |
| PR & media | $5,000 | $60,000 | PR agency retainer for industry report distribution |
| Tools, analytics, design | $3,000 | $36,000 | Enterprise analytics, multi-market tracking |
| Experiments & emerging markets | $5,000 | $60,000 | Full localization, market-specific campaigns, pricing tests |
| B2B marketing (Month 6+) | $4,000 | $48,000 | Firm outreach, conference presence, B2B content |
| **Total** | **$50,000** | **$600,000** | |

**What this buys**:
- In-house content team (not dependent on freelancers)
- Broad creator and media network
- Multi-region community presence
- Aggressive paid acquisition on all proven channels
- PR and media strategy for Day Two launch
- B2B marketing capability
- Full experimentation program

**Expected outcomes (12 months)**:
- 150K-250K total signups
- 5,000-10,000 verified payouts
- $100K-200K MRR
- Market leadership position, significant SEO advantage over PropFirmMatch

**Verdict**: Recommended only if raising $1.5M+ and confident in product-market fit after Month 3. Risk of overspending before validating core assumptions.

### 8.2 Recommended Initial Allocation

**Recommendation: Start at $5K/month, increase to $15K/month at Month 3 if leading indicators are positive.**

Rationale:
- Months 0-3 are validation, not scaling. Spending $50K/month before knowing if the rule comparison engine resonates is wasteful.
- If Month 3 targets are met (15K signups, 20% MoM organic traffic growth, 3%+ VC conversion), increase to $15K/month.
- If Month 6 targets are met (35K signups, 1,500+ payouts, first B2B inquiry), consider $50K/month.
- If Month 3 targets are NOT met, do not increase spend. Fix the product or messaging first.

**Scaling triggers**:

| Trigger | Condition | Action |
|---|---|---|
| SEO traction confirmed | >20% MoM organic traffic growth for 3 consecutive months | Increase content budget 2x |
| YouTube channel validated | >500 signups from creator content in a single month | Increase creator budget 2x |
| Google Ads CAC below target | CAC < $20 for 4 consecutive weeks | Increase Google Ads budget progressively |
| Community flywheel spinning | >30 organic payout submissions/week | Reduce cold start spend, reallocate to retention |
| B2B inbound traction | >3 inbound firm inquiries in a month | Add B2B marketing budget |

### 8.3 Total Pre-Revenue Budget Summary

| Category | Low Estimate | High Estimate | Source |
|---|---|---|---|
| Cold start data collection | $18,000 | $30,000 | Phase 2 |
| Legal (pre-launch) | $35,000 | $82,000 | Phase 3 |
| Insurance (Year 1) | $8,000 | $21,000 | Phase 3 |
| Legal defense reserve | $50,000 | $100,000 | Phase 3 |
| Infrastructure (6 months) | $1,290 | $2,280 | Phase 2 |
| Growth (3 months at $5K/mo) | $15,000 | $15,000 | This document |
| 1 FTE content ops (3 months) | $15,000 | $25,000 | Phase 2 |
| Founder salary (6 months) | $0 | $60,000 | Depends on funding |
| **Total pre-revenue minimum** | **$142,290** | **$335,280** | |

**Critical finding**: The $75K-$150K pre-revenue burn estimate from Phase 3 underestimates total needs. Including legal defense reserve ($50-100K) and realistic content ops staffing, the minimum viable pre-revenue budget is $142K-$335K. A seed raise of $300K-$500K is the practical minimum to reach revenue with adequate runway.

---

## Appendix: Growth Risks

| Risk | Likelihood | Impact | Mitigation |
|---|---|---|---|
| **PropFirmMatch adds verification before PropVerify reaches scale** | HIGH (6-18 month window) | CRITICAL | Speed. Day One launch with rule engine ASAP. Build data moat through community before competitors react. |
| **SEO takes longer than expected (12+ months to rank)** | MEDIUM | HIGH | Diversify acquisition: community + YouTube + X/Twitter cannot all fail simultaneously. Do not make SEO the only acquisition channel. |
| **Cold start fails (<400 payouts despite budget)** | MEDIUM | HIGH | Experiment 5 (incentive tiers) will reveal if the problem is incentive, targeting, or fundamental willingness. If <400 after $25K spent, reassess Day Two timeline. |
| **Community toxicity / firm-sponsored manipulation** | MEDIUM | MEDIUM-HIGH | Moderation playbook (Section 2.5). Public mod log. Fast response. Community trust is a moat — once lost, extremely hard to rebuild. |
| **UAE firm coverage delay hurts competitive positioning** | MEDIUM | MEDIUM | UAE firms (e.g., Funded Trader, The5ers) are popular. Delay means PropVerify launches with incomplete coverage. Mitigation: Be transparent ("UAE coverage coming pending legal review"). Competitors who cover UAE may attract those users first. |
| **Emerging market users don't convert to paid** | HIGH | MEDIUM | 70% of target users are in emerging markets where $9.99/month is a significant expense. May need lower regional pricing or alternative monetization (B2B data insights from emerging market data). |
| **YouTube creators demand affiliate commissions** | MEDIUM | LOW-MEDIUM | Some creators will not partner without commission. Accept this. Target creators who value content differentiation over commissions. 5 out of 15 targets is sufficient. |
| **B2C revenue insufficient without B2B** | MEDIUM | HIGH | Domain Expert's B2B estimate ($295K-$1.17M Y3) is lower than Phase 1 base case. If B2C also underperforms, PropVerify may need to find alternative revenue. Adjacent markets (signal providers, broker reviews) are the contingency. |

---

*Phase 4 Growth & Adoption Strategy complete. Growth Lead — v1.0.*
