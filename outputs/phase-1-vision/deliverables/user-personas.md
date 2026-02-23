# PropVerify — User Personas & Journey Mapping

## Challenge to the Product Lead's Single Persona

The Product Lead defined one primary persona: "The Serious Retail Trader" (Alex, 28, forex/futures, part-time). This is a reasonable starting point but collapses too many distinct behavioral patterns into one archetype. A trader who has been burned by a firm collapse behaves very differently from a newcomer researching their first challenge. A trader evaluating one firm has different needs than someone comparing five. Collapsing these into one persona risks designing for an average user who doesn't exist.

Below are three distinct personas derived from observable behavioral differences in how traders interact with prop firm information.

---

## Persona 1: "The Burned Veteran" — Kofi

| Attribute | Detail |
|---|---|
| **Age** | 32 |
| **Location** | Accra, Ghana (significant prop trading market in West Africa) |
| **Trading experience** | 4+ years, forex primarily on MT5 |
| **Prop firm experience** | Has purchased 8-12 challenges across 4 different firms |
| **Income context** | Full-time day job in finance; trading is a serious side income path |
| **Challenge spend** | $2,000-$4,000/year on challenges |
| **Key event** | Lost $1,200 in funded account profits when a firm (similar to True Forex Funds) shut down without paying |

### Goals
- Never get burned again — wants hard evidence before committing any money
- Verify payout claims independently, not through the firm's marketing
- Find a firm with a proven track record of actually paying traders in his region
- Share his experience to warn others (strong community motivation)

### Frustrations
- "I trusted YouTube reviews and lost real money. I'll never trust influencer content again."
- Affiliate sites rank firms by commission, not by reliability
- No way to verify if a firm's "99% payout success rate" is real
- Geo-specific concerns: some firms delay or deny payouts to traders in certain countries, but this is never disclosed upfront

### Behavior Patterns
- Spends 2-3 hours researching before buying any challenge
- Searches Reddit, Discord, and Telegram for firsthand payout reports
- Asks specific questions: "Has anyone from West Africa gotten paid by [Firm X] in the last 30 days?"
- Trusts verified proof (screenshots of bank transfers, timestamped withdrawal confirmations) over opinions
- Would contribute his own verified data if it helps the community

### Tech Comfort
High. Uses MT5 daily, comfortable with APIs, understands what blockchain-based verification means. Uses mobile primarily for research but desktop for trading. However, mobile data costs are a real constraint — Kofi pays per-MB and avoids image-heavy sites. He prefers text-based, fast-loading pages. Intermittent connectivity means he needs pages that load progressively and don't break on slow connections.

### Infrastructure Context
This persona represents the emerging-market trader segment (Nigeria, Ghana, India, Southeast Asia) that the Domain Expert flagged as a priority audience. Key constraints:
- Mobile data is expensive — every unnecessary image or auto-playing video costs real money
- Connectivity is intermittent — pages must degrade gracefully on 2G/3G
- Payment methods differ — bank transfers, mobile money (M-Pesa, MTN MoMo), crypto are more common than credit cards
- Geo-specific payout reliability matters — a firm that pays UK traders in 3 days may take 15 days for West African traders using different withdrawal methods

### PropVerify "Aha Moment"
Searches for the firm that burned him, sees its verification status as "Unverified — No Payout Data Submitted" or "Ceased Operations," and realizes this is the resource that would have saved him $1,200. Then searches a firm he's considering and sees "347 verified payouts in 90 days, 3.2 day avg payout time, 12 verified payouts from West Africa."

---

## Persona 2: "The Overwhelmed Newcomer" — Jessica

| Attribute | Detail |
|---|---|
| **Age** | 24 |
| **Location** | Dallas, Texas |
| **Trading experience** | 8 months, mostly demo accounts and a small personal account |
| **Prop firm experience** | None yet — actively researching her first challenge |
| **Income context** | Works full-time in marketing; has $500 budgeted for her first challenge |
| **Challenge spend** | $0 so far; willing to spend $200-$400 on the right firm |
| **Key event** | Just passed a demo challenge she set up for herself and believes she's ready for a real one |

### Goals
- Understand which firms are legitimate before spending any money
- Compare firms on clear, understandable criteria (not trading jargon)
- Feel confident she won't get scammed on her first attempt
- Find a firm with rules that match her trading style (swing trading, holds overnight)

### Frustrations
- "Every 'best prop firm' article gives a different answer. I don't know who to believe."
- Overwhelmed by the number of options — 300+ firms is paralyzing
- Rule complexity: doesn't fully understand trailing drawdown vs. static drawdown, daily loss limits vs. total loss limits. Each firm uses slightly different terminology for the same concepts, and she can't compare apples to apples.
- Scared by stories of firms not paying — doesn't know how common this actually is
- YouTube videos are 30 minutes long and still don't answer her specific questions

### Behavior Patterns
- Google searches: "best prop firm for beginners 2026," "which prop firms actually pay," "prop firm rules explained"
- Reads 2-3 articles, gets conflicting information, feels more confused
- Asks friends in a small Discord group; gets 5 different recommendations
- Wants structured comparison: a clear table of "Firm A vs. Firm B vs. Firm C"
- Would use a recommendation quiz or filter tool ("I trade forex, swing style, $300 budget — show me options")
- Would especially value a **rule comparison tool** that translates each firm's rules into standardized, plain-language terms so she can compare them directly

### Tech Comfort
Medium. Comfortable with apps and websites but not technical platforms. Does not know what an API is. Will not connect a trading account to a third party unless the process is extremely clear and trust signals are strong.

### PropVerify "Aha Moment"
Two possible entry points, both valid:
1. **Rule comparison path**: Searches "prop firm trailing drawdown explained" and lands on PropVerify's standardized rule comparison. For the first time, sees Firm A's "trailing drawdown" and Firm B's "maximum loss limit" explained in the same language, side by side. Realizes these are the same concept with different names. The confusion that paralyzed her decision lifts immediately.
2. **Filter path**: Uses the "Find Your Firm" filter tool, enters her criteria (forex, swing trading, $300 budget, US-based), and gets 5 firms ranked by verified trust score — not by who pays the highest affiliate commission.

The rule comparison path may be the stronger Day One hook because it requires no verified payout data (only publicly available rule information), making it available at launch without the cold start problem.

---

## Persona 3: "The Scaling Professional" — Marcus

| Attribute | Detail |
|---|---|
| **Age** | 35 |
| **Location** | London, UK |
| **Trading experience** | 7 years, previously worked at a prop desk, now independent |
| **Prop firm experience** | Currently funded with 3 firms simultaneously, has been funded with 6 different firms over the past 2 years |
| **Income context** | Trading is primary income; earns $4,000-$8,000/month from funded accounts |
| **Challenge spend** | $3,000-$5,000/year, treats it as a business expense |
| **Key event** | One of his three current firms has been delaying payouts — used to pay in 3 days, now taking 15+ days |

### Goals
- Monitor the health and reliability of firms he's already funded with
- Detect early warning signs before a firm collapses (delayed payouts, rule changes, support degradation)
- Optimize his portfolio of funded accounts: which firms give the best risk-adjusted terms?
- Verify his own track record for personal branding and potential investors

### Frustrations
- "I can feel when a firm is going downhill, but by the time it's obvious to everyone, it's too late."
- No centralized dashboard to monitor payout reliability trends across firms
- Spends 30 minutes per week checking Discord channels for rumors about his firms
- Can't prove his funded trading track record to anyone in a verifiable way
- Firms sometimes change rules mid-month without clear communication

### Behavior Patterns
- Checks prop firm communities daily for early signals of trouble
- Maintains a personal spreadsheet tracking payout times, rule changes, and support responsiveness
- Would pay for a monitoring service that alerts him to changes at his firms
- Active community contributor — posts payout confirmations and warns about issues
- Networks with other multi-firm traders in private groups

### Tech Comfort
Very high. Uses multiple trading platforms, APIs, automation tools. Would be an early adopter of API-based account verification. Expects professional-grade tools.

### PropVerify "Aha Moment"
Sets up his PropVerify dashboard with his 3 funded firms, and immediately sees that Firm B's average payout time has increased from 3 days to 12 days over the past 60 days, with 4 community-flagged delayed payout reports. This is the early warning signal he's been building spreadsheets to detect. PropVerify replaces his manual monitoring.

---

## Persona Comparison Matrix

| Dimension | Kofi (Burned Veteran) | Jessica (Newcomer) | Marcus (Scaling Pro) |
|---|---|---|---|
| **Primary need** | Verification & proof | Education & filtering | Monitoring & optimization |
| **Trust baseline** | Very low — burned before | Low — uncertain, cautious | Medium — trusts data, not hype |
| **Decision stage** | Evaluating specific firms | Exploring the market | Managing ongoing relationships |
| **Data depth needed** | Deep (payout proof, geo data) | Surface (scores, comparisons) | Real-time (trends, alerts) |
| **Willingness to contribute data** | High (motivated by community) | Low (doesn't have data yet) | High (if it benefits him) |
| **Price sensitivity** | Medium (burned = cautious spend) | High (first challenge, limited budget) | Low (treats as business cost) |
| **Revenue potential** | Medium (free tier + premium) | Low initially (free tier) | High (premium subscriber) |
| **Platform stickiness** | High if data is credible | Medium (may leave after choosing a firm) | Very high (ongoing monitoring) |

---

## Current User Journey: How Traders Evaluate Prop Firms Today

### Stage 1: Awareness — "I want to try funded trading"

```
Trigger: YouTube ad, social media post, friend's recommendation
    │
    ▼
Google: "what is prop trading" / "best prop firms 2026"
    │
    ▼
Lands on affiliate blog (90% of top results) or YouTube video
    │
    ▼
Gets a list of 5-10 firms ranked by... affiliate commission
(Trader doesn't know this. Thinks it's editorial judgment.)
```

**Friction**: The first information the trader encounters is compromised. They don't know affiliate incentives exist. This poisons the entire decision process from the start.

**Trust gap**: No disclosure of affiliate relationships. No way to distinguish paid rankings from genuine recommendations.

### Stage 2: Research — "Which firm should I choose?"

```
Has 3-5 firm names from initial search
    │
    ├──► Visits each firm's website
    │    - Sees polished marketing, "99% payout rate" claims
    │    - Rules page: 2,000+ words of dense terms
    │    - No independent verification of any claim
    │
    ├──► Checks Trustpilot
    │    - Sees 4.5 stars (but reviews look suspiciously similar)
    │    - Can't tell real reviews from incentivized ones
    │    - No context: is 4.5 good or bad for this industry?
    │
    ├──► Checks Reddit/Discord
    │    - Conflicting opinions: "Firm X is great" / "Firm X scammed me"
    │    - No way to verify who is telling the truth
    │    - Information is scattered across 20+ channels
    │    - Recency problem: top posts may be months old
    │
    └──► Watches YouTube reviews
         - 20-30 minute videos for a single firm
         - Reviewer has affiliate link in description
         - Rarely compares multiple firms side-by-side
```

**Friction**: The research process takes 5-15 hours spread over days or weeks. Information is fragmented, contradictory, and unverifiable. The trader must become their own analyst, synthesizing data across 4-6 sources with no structured framework.

**Trust gap**: Every source has a hidden incentive. The trader has no way to verify any claim about payout reliability, rule fairness, or firm legitimacy. They're making a $200-$600 decision based on feelings and anecdotes.

### Stage 3: Decision — "I'll go with this firm"

```
Trader picks a firm based on:
    │
    ├── "Most recommended" (affiliate-driven)
    ├── Cheapest challenge fee (not correlated with reliability)
    ├── Best marketing (not correlated with reliability)
    ├── A friend's recommendation (sample size of 1)
    └── "Gut feeling" (unreliable)
    │
    ▼
Purchases challenge: $200-$600
    │
    ▼
Moment of commitment — money is spent, can't undo
(Anxiety peaks here. "Did I pick the right firm?")
```

**Friction**: The decision is made with low confidence. Post-purchase anxiety is high. There's no "return policy" for a bad decision. The trader immediately starts seeking reassurance, which drives them back to the same unreliable information sources.

**Trust gap**: At the moment of highest financial commitment, the trader has the least reliable information. This is the core design failure of the current ecosystem.

### Stage 4: Challenge — "Trading to pass"

```
Trader begins the challenge
    │
    ├── Discovers rule nuances not clear from the website
    │   (e.g., "trailing drawdown resets at midnight UTC, not local time")
    │
    ├── Unclear if certain trading behaviors are allowed
    │   (e.g., "Is holding over the weekend really penalized?")
    │
    └── No neutral place to ask about ambiguous rules
        (Firm's support is not neutral; Discord answers vary)
    │
    ▼
Either passes or fails the challenge
```

**Friction**: Rule ambiguity creates stress during the challenge. The trader doesn't know if a specific action will result in disqualification until it happens. Firm support is not a neutral party.

**Trust gap**: Rules are written by the firm, interpreted by the firm, enforced by the firm. No independent arbitration or standardized definitions.

### Stage 5: Payout — "Will I actually get paid?"

```
Trader passes and requests payout
    │
    ├── Waiting period (advertised: 3-5 days; actual: ???)
    │   - No visibility into where the payout is in the process
    │   - No benchmark: is 7 days normal or a red flag?
    │
    ├── Possible denial scenarios:
    │   - "You violated rule X" (rule was ambiguous)
    │   - "Your trading pattern is flagged" (no clear criteria)
    │   - Firm goes silent (worst case)
    │
    └── Payout received (best case)
        - No way to share this as verified proof
        - Screenshot can be faked; no one trusts it
```

**Friction**: The payout waiting period is the highest-anxiety phase. The trader has done everything right but has no control over the outcome. No progress indicators, no benchmarks, no recourse.

**Trust gap**: This is where the entire system breaks down. Even positive outcomes (payouts received) can't be credibly shared because there's no verification mechanism.

### Stage 6: Post-Experience — "Should I continue?"

```
Trader reflects on the experience
    │
    ├── Good experience: wants to share but can't prove it
    │   - Posts on Discord: "Got paid!" + screenshot
    │   - Others skeptical: "Could be fake" or "Shill"
    │
    ├── Bad experience: wants to warn but has limited reach
    │   - Posts on Reddit: gets buried in 24 hours
    │   - No structured way to file a complaint
    │   - Firm can counter with fake positive reviews
    │
    └── Decides whether to continue with same firm or try another
        (If trying another: returns to Stage 1 with all the same problems)
```

**Friction**: The feedback loop is broken. Positive and negative experiences don't accumulate into reliable market intelligence. Each trader's journey is isolated. Institutional memory is fragmented across Discord channels and Reddit threads.

**Trust gap**: There's no mechanism for verified outcomes to flow back into the decision-making process for future traders. Knowledge is lost, not compounded.

---

## Current Journey Summary: ASCII Flow

```
┌──────────────┐    ┌──────────────┐    ┌──────────────┐
│  AWARENESS   │───►│  RESEARCH    │───►│  DECISION    │
│              │    │              │    │              │
│ Affiliate    │    │ 5-15 hours   │    │ Low          │
│ blogs,       │    │ fragmented,  │    │ confidence,  │
│ YouTube ads  │    │ contradictory│    │ $200-$600    │
│              │    │ info         │    │ commitment   │
│ TRUST: ZERO  │    │ TRUST: LOW   │    │ TRUST: LOW   │
└──────────────┘    └──────────────┘    └──────────────┘
                                              │
                                              ▼
┌──────────────┐    ┌──────────────┐    ┌──────────────┐
│  POST-       │◄───│  PAYOUT      │◄───│  CHALLENGE   │
│  EXPERIENCE  │    │              │    │              │
│              │    │ High anxiety,│    │ Rule         │
│ Feedback     │    │ no progress  │    │ ambiguity,   │
│ loop is      │    │ visibility,  │    │ no neutral   │
│ broken       │    │ no benchmarks│    │ support      │
│              │    │              │    │              │
│ TRUST: ???   │    │ TRUST: LOW   │    │ TRUST: MED   │
└──────────────┘    └──────────────┘    └──────────────┘
```

---

## Opportunity Map: Where PropVerify Intervenes

### Intervention 1: Replace Awareness Sources (Stage 1)

**Current state**: First touch is affiliate content.
**PropVerify state**: SEO-optimized, non-affiliate content ranks for "best prop firms [year]" queries. Trader's first encounter is with verified data.

```
Current:  Google ──► Affiliate blog ──► Biased list
PropVerify: Google ──► PropVerify ──► Verified rankings
```

**Impact**: High. Fixing the entry point fixes the entire downstream journey.
**Difficulty**: High. Competing with well-funded affiliate SEO is a significant challenge.

### Intervention 2: Structure the Research Phase (Stage 2)

**Current state**: 5-15 hours across 4-6 fragmented sources.
**PropVerify state**: One destination with structured comparison, verified data, and filtering tools.

```
┌─────────────────────────────────────────────────────────┐
│  PROPVERIFY COMPARISON VIEW                             │
│                                                         │
│  Filter: [Forex ▼] [Swing ▼] [$200-400 ▼] [US ▼]     │
│                                                         │
│  ┌─────────────┬─────────────┬─────────────┐           │
│  │ FIRM A      │ FIRM B      │ FIRM C      │           │
│  │ Trust: 8.7  │ Trust: 7.2  │ Trust: 9.1  │           │
│  │ Payouts: 347│ Payouts: 89 │ Payouts: 512│           │
│  │ Avg Time: 3d│ Avg Time: 8d│ Avg Time: 2d│           │
│  │ Rules: 8/10 │ Rules: 5/10 │ Rules: 9/10 │           │
│  │ Price: $299 │ Price: $199 │ Price: $349  │           │
│  │ [Details]   │ [Details]   │ [Details]   │           │
│  └─────────────┴─────────────┴─────────────┘           │
│                                                         │
│  Showing 3 of 47 firms matching your criteria           │
│  Sort by: [Trust Score ▼]                               │
└─────────────────────────────────────────────────────────┘
```

**Impact**: Very high. This is the core value proposition. Research time drops from hours to minutes. Confidence goes from low to high.
**Difficulty**: Medium. Requires data collection infrastructure but the UI pattern is well-understood (structured comparison).

### Intervention 3: Increase Decision Confidence (Stage 3)

**Current state**: Decision made on gut feeling with post-purchase anxiety.
**PropVerify state**: Decision backed by verified data. Post-purchase anxiety replaced by confidence.

**Key design elements**:
- "Traders like you chose..." recommendations based on trading style and budget
- Community confidence indicator: "87% of verified traders would choose this firm again"
- Risk disclosure: "3 payout delays reported in the last 30 days — within normal range for this firm's volume"

**Impact**: High. Reduces the psychological cost of the decision and decreases post-purchase regret.
**Difficulty**: Low-medium. Mostly presentation and data aggregation.

### Intervention 4: Standardized Rule Comparison Engine (Stages 2-4) — DAY ONE HOOK

**Current state**: Dense, firm-written rules that are ambiguous and inconsistently enforced. Each firm uses different terminology for equivalent concepts. Traders cannot compare rules across firms without becoming subject-matter experts.

**PropVerify state**: A standardized rule comparison engine that normalizes terminology across all firms into a consistent framework with plain-language explanations.

**Why this is the Day One feature** (per Domain Expert input): Unlike verified payout data (which requires community contribution and suffers from the cold start problem), the rule comparison engine can be built from publicly available information. PropVerify's team reads each firm's rules, maps them to a standardized taxonomy, and presents them in a consistent format. No firm cooperation required. No community data required. Immediately useful at launch.

```
┌─────────────────────────────────────────────────────────────────┐
│  RULE COMPARISON: FIRM A vs FIRM B vs FIRM C                    │
│                                                                 │
│  ┌──────────────────┬────────────┬────────────┬────────────┐   │
│  │ Rule (Standard)  │ FIRM A     │ FIRM B     │ FIRM C     │   │
│  ├──────────────────┼────────────┼────────────┼────────────┤   │
│  │ Max Daily Loss   │ 5% of      │ 4% of      │ 5% of      │   │
│  │                  │ initial    │ initial    │ balance    │   │
│  │                  │ balance    │ balance    │ (changes!) │   │
│  ├──────────────────┼────────────┼────────────┼────────────┤   │
│  │ Total Drawdown   │ 10%        │ 8%         │ 10%        │   │
│  │ Type             │ Static     │ Trailing   │ Trailing   │   │
│  │                  │            │ (EOD)      │ (Real-time)│   │
│  ├──────────────────┼────────────┼────────────┼────────────┤   │
│  │ Weekend Holding  │ Allowed    │ Allowed    │ Must close │   │
│  │                  │            │ (no swap)  │ by Friday  │   │
│  ├──────────────────┼────────────┼────────────┼────────────┤   │
│  │ News Trading     │ Allowed    │ Not during │ 2-min      │   │
│  │                  │            │ high-impact│ blackout   │   │
│  ├──────────────────┼────────────┼────────────┼────────────┤   │
│  │ Profit Split     │ 80/20      │ 80/20      │ 90/10      │   │
│  │                  │            │ (scaling)  │ (fixed)    │   │
│  └──────────────────┴────────────┴────────────┴────────────┘   │
│                                                                 │
│  ⚠ FIRM C: "Total Drawdown" is real-time trailing, meaning     │
│  your max drawdown threshold changes with every tick. This is   │
│  significantly more restrictive than Firm A's static drawdown.  │
│  [Learn more: What's the difference?]                           │
│                                                                 │
│  Clarity Score:  FIRM A: 8.2  |  FIRM B: 7.0  |  FIRM C: 5.4  │
└─────────────────────────────────────────────────────────────────┘
```

**Community enhancement layer** (post-launch): Once traders contribute data, add community-reported interpretation notes below each rule — "3 traders report that weekend holding at Firm B triggered a warning even though the rules say it's allowed."

```
┌─────────────────────────────────────────────────────────┐
│  FIRM A — RULE CLARITY REPORT (DETAILED VIEW)           │
│                                                         │
│  Overall Clarity Score: 8.2/10                          │
│                                                         │
│  ┌──────────────────────┬──────────┬──────────────────┐ │
│  │ Rule                 │ Clarity  │ Community Notes   │ │
│  ├──────────────────────┼──────────┼──────────────────┤ │
│  │ Max Daily Loss       │ Clear    │ "Resets at        │ │
│  │                      │          │  midnight UTC"    │ │
│  ├──────────────────────┼──────────┼──────────────────┤ │
│  │ Trailing Drawdown    │ Moderate │ "Locks at high    │ │
│  │                      │          │  water mark, not  │ │
│  │                      │          │  at end of day"   │ │
│  ├──────────────────────┼──────────┼──────────────────┤ │
│  │ Weekend Holding      │ Unclear  │ "3 traders report │ │
│  │                      │ ⚠        │  different answers│ │
│  │                      │          │  from support"    │ │
│  └──────────────────────┴──────────┴──────────────────┘ │
└─────────────────────────────────────────────────────────┘
```

**Impact**: Very high. This is the strongest Day One feature because it solves a real problem immediately without requiring any user-generated data. It also serves as the primary SEO asset — pages like "Firm A vs. Firm B rules comparison" are exactly what traders are searching for.
**Difficulty**: Low-medium. Labor-intensive (must manually read and normalize rules for 50-100 firms) but technically simple. No API integrations, no community infrastructure needed.
**Cold start mitigation**: This feature is immune to the cold start problem. It can be complete and authoritative on Day One.

### Intervention 5: Benchmark the Payout Experience (Stage 5)

**Current state**: Trader waits in anxiety with no benchmarks.
**PropVerify state**: Real-time payout tracking with benchmarks and alerts.

**Key design elements**:
- "Average payout time for this firm: 3.2 days. You've been waiting 2 days. This is normal."
- "If you haven't received your payout by day 7, here's what to do."
- Community payout feed: see verified recent payouts from the same firm in real time

**Impact**: High. Transforms the most anxious phase into a transparent, benchmarked experience.
**Difficulty**: Medium. Requires ongoing data from verified traders.

### Intervention 6: Close the Feedback Loop (Stage 6)

**Current state**: Experiences are lost, not compounded.
**PropVerify state**: Verified outcomes flow back into the system, improving data for future traders.

```
Trader verifies payout ──► PropVerify database updates
                           │
                           ├──► Firm's trust score adjusts
                           ├──► Payout time benchmarks update
                           ├──► Community sees verified proof
                           └──► Next trader's research is better
```

**Impact**: Very high. This is the flywheel. Each verified outcome makes the platform more valuable.
**Difficulty**: High. This is the cold-start problem — the first 100-500 verified outcomes are the hardest.

---

## The "Aha Moment" Analysis

### Definition
The "aha moment" is the first instant a user experiences PropVerify's core value proposition — the moment they think "this is what I've been looking for" and their behavior shifts from exploration to commitment.

### Aha Moment by Persona

| Persona | Day One Aha Moment (Rule Engine) | Day Two Aha Moment (Verified Data) |
|---|---|---|
| **Jessica (Newcomer)** | Sees Firm A's "trailing drawdown" and Firm B's "max loss limit" explained in the same language, side by side. Confusion lifts. "I can actually compare these firms now." | Uses trust score filters and gets a manageable, ranked shortlist based on verified payout data. |
| **Kofi (Burned Veteran)** | Sees the firm that burned him flagged with a low clarity score and ambiguous payout terms. "This tool would have warned me." | Sees verified payout data including geo-specific reports. "12 traders in West Africa got paid by Firm X in the last 30 days, with proof." |
| **Marcus (Scaling Pro)** | Compares rule changes across his 3 funded firms — notices one firm quietly tightened its drawdown rules. "I would have missed this." | Sees payout trend data showing his firm's average payout time has doubled in 60 days. Actionable early warning. |

### Design Implication: Day One vs. Day Two

The Domain Expert's insight about the rule comparison engine changes the activation strategy. PropVerify has two distinct phases of value delivery:

- **Day One value** (no community data required): Standardized rule comparison engine. Built from publicly available firm rules. Immune to the cold start problem. Serves all three personas immediately.
- **Day Two value** (requires community data): Verified payout scores, trend monitoring, geo-specific data. This is the deeper, stickier value — but it requires the data flywheel to be spinning.

The rule comparison engine is the **hook**. Verified payout data is the **moat**. The product must launch with the hook fully built while the moat accumulates.

Entry points by persona:
- **Jessica** needs to land on the **rule comparison tool** (Day One) or **comparison/filter tool** (Day Two)
- **Kofi** needs to land on a **firm profile page** with rule clarity data (Day One) and verified payout proof (Day Two)
- **Marcus** needs the **rule change tracker** (Day One) and **monitoring dashboard with trends** (Day Two)

PropVerify's information architecture must support all three entry points, not force a single funnel.

### Time to Aha Moment — Target

```
┌─────────────────────────────────────────────────────┐
│  Landing on PropVerify                              │
│         │                                           │
│         ▼                                           │
│  Search or filter for a firm (5 seconds)            │
│         │                                           │
│         ▼                                           │
│  See verified payout data / trust score (5 seconds) │
│         │                                           │
│         ▼                                           │
│  COMPARE with another firm (10 seconds)             │
│         │                                           │
│         ▼                                           │
│  ★ AHA MOMENT ★  (< 30 seconds from landing)       │
│  "This data is real and I can't get it anywhere     │
│   else."                                            │
└─────────────────────────────────────────────────────┘
```

The aha moment MUST occur before any signup wall. The value must be visible immediately. Gating data behind registration will kill adoption.

---

## Trust Signal Requirements by Stage

### Pre-Visit: "Should I even click on this?"

| Trust Signal | Purpose | Priority |
|---|---|---|
| Non-affiliate positioning in search results | Differentiate from affiliate blogs | Critical |
| Clear domain name that signals neutrality | "PropVerify" is good — implies verification, not recommendation | Already addressed |
| Social proof in meta descriptions | "Based on 12,000 verified payouts" | High |

### First Visit: "Is this site legitimate?"

| Trust Signal | Purpose | Priority |
|---|---|---|
| No affiliate links visible anywhere | Immediate differentiation from competitors | Critical |
| Methodology disclosure | "How we verify" page — transparency about data sources | Critical |
| Data recency indicators | "Last updated: 2 hours ago" | High |
| Verified payout count (global) | "12,347 verified payouts tracked" | High |
| Clean, professional design | Signals investment and seriousness | High |
| No pop-ups, no aggressive CTAs | Signals confidence, not desperation | Medium |

### During Research: "Can I trust this data?"

| Trust Signal | Purpose | Priority |
|---|---|---|
| Verification badge on each data point | Distinguish verified from community-reported data | Critical |
| Source transparency | "Based on 89 verified payouts and 234 community reports" | Critical |
| Negative data displayed honestly | Firms with problems shown accurately — proves impartiality | Critical |
| Methodology for each score | "Trust score = weighted average of payout reliability (40%), rule clarity (25%), support quality (20%), financial stability (15%)" | High |
| Date stamps on all data | "Payout time based on data from last 90 days" | High |
| Community contributor count | "412 verified traders have contributed data for this firm" | Medium |

### During Decision: "Should I trust this recommendation?"

| Trust Signal | Purpose | Priority |
|---|---|---|
| "We don't earn affiliate commissions" disclosure | Directly addresses the core trust problem | Critical |
| Revenue model transparency | "PropVerify earns revenue from [X], not from recommending firms" | High |
| Risk warnings alongside recommendations | "This firm has a high trust score but is relatively new (6 months of data)" | High |
| Community decision data | "72% of traders with your profile chose Firm A or Firm C" | Medium |

### Post-Decision: "Did I make the right choice?"

| Trust Signal | Purpose | Priority |
|---|---|---|
| Firm monitoring alerts | "You're tracking Firm A. No changes in the last 30 days." | High |
| Payout benchmark updates | "Firm A paid 47 verified payouts this month, avg 3.1 days" | High |
| Community activity feed | Recent verified experiences from the same firm | Medium |

---

## Design Principles for PropVerify

1. **Data before registration.** The aha moment must occur before any login wall. Users must see verified data for free. Gating core value behind signup will prevent adoption in a market where trust is already low.

2. **Show the negative.** Displaying unflattering data about some firms is the single strongest trust signal. If every firm looks good, users will assume the data is bought. PropVerify must be willing to show when a firm has problems — this is what makes it credible.

3. **Distinguish verified from unverified.** Every data point must have a clear verification status. Mixing verified payout data with unverified community reports without clear labeling will undermine the core value proposition.

4. **Progressive depth.** Surface layer: trust score, payout count, price. Mid layer: payout time trends, rule clarity breakdown, community reports. Deep layer: individual verified payout records, methodology details, raw data. Let users go as deep as they want without forcing depth on casual users.

5. **Mobile-first, low-bandwidth-first.** Traders research on mobile during breaks, commutes, and while watching charts. The comparison and research experience must be fully functional on mobile. But "mobile-first" must also account for emerging market constraints (Nigeria, India, Ghana, Southeast Asia — a significant share of the prop trading audience). This means: text-first design with images loaded only on demand, pages that work on 2G/3G connections, minimal JavaScript, progressive loading, and a total page weight target under 200KB for core comparison views. A trader in Lagos paying per-MB of data should be able to compare three firms without burning through their data plan.

6. **Neutral language.** PropVerify does not "recommend" firms. It "ranks by verified data." It does not say a firm is "good" or "bad." It says a firm has "347 verified payouts with 3.2 day average" and lets the trader decide. This protects against legal risk and reinforces neutrality.

---

## Open Questions and Risks

### Open Questions

1. **Cold start problem — partially mitigated.** The Domain Expert's rule comparison engine suggestion significantly reduces the cold start risk. The rule engine can be authoritative on Day One using only publicly available firm data. However, the verified payout layer (which is the deeper moat) still faces the cold start problem. Open question: what's the activation strategy to convert Day One rule-engine users into Day Two data contributors?

2. **Geo-specific needs — confirmed as real.** The Domain Expert emphasized emerging markets (Nigeria, India, Southeast Asia) as priority audiences. Kofi's persona now includes infrastructure constraints (bandwidth, connectivity, payment methods). Open question for Phase 2: should geo-specific payout data be a launch feature or a post-launch enhancement? The rule comparison engine is geo-neutral (rules are the same globally), but payout reliability is not.

3. **Jessica's retention gap — accepted as structural.** Jessica is traffic, not a recurring user. The business model must be viable without her retention. Open question: can the rule comparison engine create a retention hook for newcomers? If PropVerify tracks rule changes over time and alerts users who've bookmarked firms, Jessica has a reason to return even before she's funded.

4. **Rule comparison engine scope**: How many firms must the rule engine cover at launch to be credible? The top 20 by market share? The top 50? Every firm that advertises? This is a labor question — each firm's rules must be manually read, normalized, and maintained. The Systems Architect should weigh in on whether this can be partially automated.

### UX Risks

1. **Trust transfer problem**: PropVerify needs users to trust it in order to solve their trust problem. But why would traders — who have been burned by every other information source — trust a new platform? The rule comparison engine helps here: it makes verifiable claims (you can check the firm's rules yourself), which is a lower trust bar than verified payout data (you have to trust PropVerify's verification methodology). Starting with verifiable, checkable content builds credibility for the later unverifiable claims.

2. **Data sparsity at launch — reduced but not eliminated.** The rule comparison engine ensures firm profiles are not empty on Day One. But the payout verification section of each firm profile will be empty initially. Design implication: firm profiles must lead with rule data (available Day One) and present payout data as a "growing" section with clear messaging — "12 verified payouts so far. Help us grow this number by verifying yours." Empty shelves are acceptable if they're clearly labeled as "under construction" rather than "no data exists."

3. **Incentive perception risk**: If prop firms pay PropVerify for "verified badges" or enhanced listings, users may perceive PropVerify as just another pay-to-play review site. The separation between paid features (analytics for firms, enhanced listings) and trust scores (never influenced by payment) must be architecturally enforced and visually clear. Any blurring of this line destroys the value proposition. The Product Lead has added four architectural safeguards in v2 of the value proposition — these should be visible in the UI, not just in the documentation.

4. **Emerging market UX risk**: If the initial design targets US/UK broadband users and mobile-optimizes later, the emerging market audience (which may be the largest segment by volume) will have a poor first experience. The 200KB page weight target and text-first design must be primary constraints from the first design sprint, not responsive retrofits.
