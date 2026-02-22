# Phase 1: Vision & Problem Framing — PropVerify

---

## 1. Problem Statement

### The Problem (Product Lead)

The funded prop firm industry generates an estimated $2-4B in annual challenge fees globally, with 500+ active firms competing for retail traders' money. Yet there is no neutral, data-driven source of truth about which firms are legitimate, which actually pay out, and which traders have genuinely passed evaluations.

**Who has this problem:**
- **Retail traders** evaluating which prop firm to spend $200-$1,000+ on a challenge — they face information asymmetry that costs them money and time
- **Legitimate prop firms** who can't differentiate themselves from scams and must over-invest in marketing to build trust
- **The broader ecosystem** (affiliates, educators, content creators) that lacks verifiable data to make honest recommendations

**How bad it is:**
- Traders lose an estimated $500M-$1B annually on challenges at firms that will never pay out, change rules retroactively, or collapse
- The MyForexFunds shutdown (2023) alone affected 135,000+ traders with $300M+ in frozen funds
- Trustpilot is gamed — firms buy positive reviews and suppress negative ones
- Affiliate blogs rank firms by commission rate, not quality
- YouTube "reviews" are paid sponsorships disguised as independent analysis

**The cost of the status quo:**
- For an individual trader: $500-$3,000/year wasted on challenges at unreliable firms
- For the industry: trust erosion suppresses total market size — experienced traders avoid prop firms entirely
- For legitimate firms: 30-50% higher customer acquisition costs because they must overcome industry-wide skepticism

### Domain Expert Validation

The problem is real and acute. Specific manifestations:

1. **MyForexFunds (2023)**: Canadian regulators shut down the firm, revealing it operated as a B-book with no real market execution. Traders had no way to verify this beforehand.

2. **The5%ers rule changes (2024)**: Retroactive rule modifications affecting funded traders, generating community backlash. No neutral arbiter existed to document or mediate.

3. **TrueForexFunds payout delays (2024)**: Weeks-long payout delays with poor communication. Traders had no way to see aggregate payout data before committing.

4. **Multiple firm collapses (2023-2025)**: Dozens of smaller firms disappeared overnight. No early-warning system existed despite visible signs (slowing payouts, support degradation).

The pattern is consistent: traders discover problems only after they've already lost money, because information flows through unreliable channels (influencers, Discord rumors, affiliate content).

### Why Now

- **Post-crisis demand**: The MyForexFunds collapse created a market of actively skeptical traders seeking verification
- **Data availability**: Trading platforms generate structured data (trade histories, account statements) that can be cryptographically verified
- **Regulatory momentum**: Regulators in Canada, US, and EU are scrutinizing the industry, creating demand for compliance-oriented transparency
- **Community infrastructure**: Discord and Telegram communities are mature enough to be data-collection channels
- **AI/automation**: Modern tools make it feasible to aggregate, verify, and score data at scale with a small team

---

## 2. Key Insight

**In a gold rush, sell shovels.**

Every other player in the prop firm ecosystem is either (a) a prop firm competing for traders' challenge fees, or (b) an affiliate/influencer monetizing through commissions. Both have structural conflicts of interest — firms profit from failure, and affiliates profit from referrals regardless of quality.

PropVerify occupies the only structurally neutral position in the ecosystem: a platform that profits from transparency itself. The more trustworthy and accurate PropVerify is, the more valuable it becomes. This is a fundamentally different incentive alignment than any current player.

**The non-obvious part**: PropVerify doesn't need to verify trades on-chain or build complex cryptographic proofs to start. It can begin with crowdsourced, structured data collection (payout screenshots, account statements, rule documentation) combined with statistical analysis — effectively building a "credit rating agency" for prop firms. The technical moat deepens over time as the dataset grows.

---

## 3. Value Proposition

**One sentence:** PropVerify is the Glassdoor for prop firms — a neutral platform where traders verify payout claims, compare rules transparently, and check firm reliability before spending money.

### The "So What?" Test

- *"We rate prop firms."* → So what?
- *"Traders can see verified payout data before choosing a firm."* → So what?
- *"They avoid losing $500-$3,000/year on unreliable firms and concentrate spend on firms that actually pay."* → That's concrete value.

For prop firms:
- *"We display your firm's data."* → So what?
- *"Traders see your verified payout rate, which is higher than competitors'."* → So what?
- *"You reduce your CAC by 20-40% because trust is pre-established before the trader reaches your site."* → That's concrete value.

### The "10x Better" Test

Current alternatives:
- Trustpilot: manipulated ratings, no structured data, no prop-firm-specific framework → PropVerify is purpose-built
- Affiliate blogs: financially conflicted, no verification → PropVerify is structurally neutral
- Discord/Telegram: anecdotal, unsearchable, ephemeral → PropVerify is structured, persistent, searchable
- YouTube reviews: pay-to-play, entertainment over accuracy → PropVerify is data-driven

PropVerify is not 10% better than Trustpilot — it's a different category. It's the first structured, verified, prop-firm-specific intelligence platform.

### Moment of Magic

A trader is considering a $500 challenge at a firm they found through a YouTube ad. They search PropVerify and see:
- **Payout Score: 72/100** (based on 340 verified payouts out of 890 reported funded traders)
- **Rule Clarity Score: 45/100** (3 documented cases of retroactive rule changes)
- **Community Sentiment: Mixed** (trending negative over last 60 days)
- **Comparison**: Two alternative firms with better scores at similar price points

In 30 seconds, the trader made a better decision than hours of Discord research would produce. That's the magic.

---

## 4. Target Audience

### Primary Persona: "Research-First Trader" — Marcus

- **Demographics**: Male, 25-40, intermediate trading experience (1-3 years), based in US/EU/UK/SEA
- **Behavior**: Has attempted 2-5 prop firm challenges, passed at least one, been burned at least once (payout delay, rule dispute, or firm collapse)
- **Income**: $40K-$100K from primary job; trading is a serious side pursuit, not a hobby
- **Tech comfort**: Uses Discord daily, follows trading Twitter/X, comfortable with data dashboards
- **Current behavior**: Spends 2-5 hours researching before buying a challenge. Reads Reddit threads, watches 3-4 YouTube reviews, asks in Discord. Still feels uncertain.
- **Pain**: "I've wasted $2,000 on firms that didn't pay. I don't trust reviews anymore. I just want to see the numbers."
- **Willingness to pay**: Would pay $10-$30/month for reliable intelligence that saves him from one bad $300 challenge

### Secondary Persona: "Volume Trader" — Sarah

- **Demographics**: Female, 22-35, active in 3+ prop firm challenges simultaneously
- **Behavior**: Treats prop firm challenges as a portfolio — buys multiple, expects to fail most, profits from the few that pay
- **Pain**: Needs to rapidly assess which firms are worth the churn. Optimizes for payout reliability and speed, not just rules.
- **Value**: Power user — contributes data (payout proofs) and consumes data at high velocity

### Tertiary Persona: "Prop Firm Operator" — James

- **Demographics**: Founder or operations lead at a legitimate mid-tier prop firm ($5M-$50M annual revenue)
- **Pain**: Spends 40% of marketing budget overcoming trust objections. Competitors with worse payout records outmarket him through affiliate spend.
- **Value**: Would pay premium for a "PropVerify Verified" badge and access to competitive intelligence

### Current User Journey (How They Solve It Today)

```
Sees YouTube ad → Searches "[Firm Name] review" →
Finds affiliate blog (unhelpful) → Searches Reddit/Discord →
Finds 3 positive posts (could be shills) and 2 negative posts (could be bitter) →
Still uncertain → Either takes the risk or gives up entirely
```

**Key friction points:**
1. No structured data — everything is anecdotal
2. Can't distinguish paid reviews from genuine ones
3. No way to compare firms on standardized criteria
4. Information is scattered and ephemeral (Discord messages disappear in the scroll)
5. No historical tracking (was this firm better 6 months ago? Worse?)

---

## 5. Competitive Analysis

| Existing Solution | What It Does Well | Where It Falls Short | PropVerify Differentiation |
|---|---|---|---|
| **Trustpilot** | Brand recognition, general review infrastructure | Easily gamed, not prop-firm-specific, no structured data, no payout verification | Purpose-built for prop firms, structured scoring, verification layer |
| **WikiFX** | Broker/forex focus, some firm data | Monetized through advertising, limited prop firm coverage, outdated data, poor UX | Prop-firm-first, community-driven data, real-time |
| **PropFirmMatch** | Prop firm comparison tool | Affiliate-funded (conflict of interest), limited to self-reported data, no verification | Neutral funding model, verified data, community contributions |
| **Forex Peace Army** | Long-running review site, some investigative content | Outdated interface, slow updates, pay-to-remove-reviews allegations, no structured scoring | Modern UX, real-time data, transparent methodology |
| **Reddit r/proptrading** | Authentic trader discussions, no commercial bias | Unstructured, unsearchable, no aggregate data, ephemeral | Structured, persistent, aggregated, searchable |
| **Discord communities** | Real-time trader sentiment, specific experiences | Ephemeral, fragmented across servers, no verification, echo chambers | Centralized, verified, comparable across firms |
| **YouTube reviewers** | Entertaining, accessible, visual | Pay-to-play, no standardized criteria, entertainment over accuracy | Data-driven, standardized, transparent methodology |

### Genuine White Space

No existing solution combines:
1. **Neutrality** (not funded by the firms being rated)
2. **Verification** (structured evidence, not just opinions)
3. **Specificity** (purpose-built for prop firms, not generic reviews)
4. **Aggregation** (scores across multiple dimensions, not single reviews)
5. **Timeliness** (real-time or near-real-time data, not static pages)

This white space is the opportunity.

---

## 6. Market Sizing

### Bottom-Up Methodology

**Total Addressable Market (TAM): ~$800M-$1.2B/year**
- Global retail traders active in prop firm challenges: ~3-5M
- Average annual spend on challenges per trader: $200-$600
- Adjacent revenue (firm subscriptions, data licensing, premium features): estimated at 15-20% of trader spend
- Total ecosystem value accessible to an intelligence platform: $800M-$1.2B

**Serviceable Addressable Market (SAM): ~$120M-$200M/year**
- English-speaking traders actively researching firms before purchase: ~1-2M
- Conversion to paid intelligence product: 5-10% (comparable to Glassdoor's free-to-paid funnel)
- Average revenue per paying user: $120-$200/year ($10-$15/month)
- Prop firm subscriptions (500 firms × $500-$2,000/month for premium listing/verification): $3M-$12M/year
- SAM = $60M-$200M from trader subscriptions + $3M-$12M from firm subscriptions

**Serviceable Obtainable Market (SOM): ~$2M-$8M/year (Year 1-2)**
- Realistic early users: 50,000-100,000 registered (free tier)
- Paid conversion: 3-5% = 1,500-5,000 paying users
- At $15/month average: $270K-$900K/year from traders
- Early firm partnerships: 20-50 firms × $300-$1,000/month = $72K-$600K/year
- Affiliate/referral revenue on verified recommendations: $500K-$2M/year
- SOM = $842K-$3.5M (conservative) to $2M-$8M (optimistic)

### Benchmark Validation
- Glassdoor reached $200M ARR serving job-seekers with employer reviews — analogous model
- G2 (software reviews) reached $100M+ ARR — similar B2B + B2C review marketplace
- These are larger markets, but the unit economics (high willingness to pay in financial decisions) are favorable

---

## 7. Business Model — "Sell Shovels" Framework

PropVerify is NOT a prop firm. It does not take on trading risk, allocate capital, or manage trader accounts. It sells intelligence and trust infrastructure.

| Revenue Stream | Model | Est. Revenue (Year 2) | Notes |
|---|---|---|---|
| Freemium trader subscriptions | Free tier (basic scores) + Premium ($10-$20/mo for deep data, alerts, comparisons) | $500K-$2M | Core B2C revenue |
| Prop firm verification badges | Firms pay for verified status and enhanced profiles | $500K-$3M | "PropVerify Verified" badge is the key product for firms |
| Referral/affiliate fees (transparent) | Clearly labeled referral links to verified firms only | $300K-$1.5M | Differentiated by transparency — users know it's a referral |
| Data licensing / API | Aggregated, anonymized industry data sold to researchers, regulators, investors | $100K-$500K | Long-term moat builder |
| Advertising (limited, labeled) | Prop firms can sponsor placements, clearly marked | $200K-$800K | Secondary — must not compromise neutrality |

**Key unit economics:**
- Cost to acquire a registered user: $2-$8 (content marketing, SEO, community)
- Cost to acquire a paying user: $30-$80 (through free-tier funnel)
- LTV of a paying trader: $120-$300 (10-18 month retention at $12-$15/month)
- LTV:CAC ratio target: 3:1 to 5:1

---

## 8. Assumption Register

| # | Assumption | Risk Level | Testable? | Validation Method |
|---|---|---|---|---|
| A1 | Traders will submit payout proofs and account data to a third-party platform | High | Yes | MVP with 100 beta users — measure submission rate |
| A2 | A scoring methodology can be designed that traders trust as neutral | High | Yes | Publish methodology, measure community reception |
| A3 | Prop firms will pay for verification badges rather than ignore/attack the platform | High | Yes | Direct outreach to 10 firms in beta |
| A4 | The data collected can meaningfully distinguish good firms from bad | Medium | Yes | Backtest scoring against known outcomes (firms that collapsed vs. survived) |
| A5 | Traders will pay $10-$20/month for premium intelligence | Medium | Yes | Landing page test with pricing, measure conversion intent |
| A6 | SEO and content marketing can drive sufficient organic traffic in a niche market | Medium | Yes | Keyword research + 90-day content experiment |
| A7 | The platform won't be legally challenged by firms receiving poor ratings | High | Partially | Legal review of fair reporting protections (Section 230, fair comment) |
| A8 | Neutrality can be maintained as revenue from firms grows | Medium | No (ongoing) | Governance structure, editorial independence policy, public methodology |
| A9 | The market won't be disrupted by a prop firm building this in-house | Low | No | Monitor competitive moves; first-mover + data moat provides protection |
| A10 | Regulatory scrutiny of prop firms increases (favorable for PropVerify) | Medium | No | Monitor regulatory developments; product works under multiple scenarios |

---

## 9. Open Questions for Subsequent Phases

- **Systems Architect**: What is the simplest technical architecture that can collect, verify, and score prop firm data? What's the MVP stack — can this start as a structured database + web app without complex infrastructure?

- **Security Specialist**: What are the fraud vectors for data submission? How do we prevent firms from submitting fake positive data or competitors from submitting fake negative data? How do we handle doxxing risk for traders who submit data?

- **Legal Advisor**: What legal protections exist for a review/rating platform that publishes negative assessments of businesses? How does Section 230 apply? What about international jurisdictions where defamation law is stricter (UK, Singapore)? Are there licensing requirements for financial information platforms?

- **Incentive Designer**: How do we incentivize traders to submit verified data without creating gaming opportunities? What reward structure (points, reputation, premium access) maximizes data quality?

- **Growth Lead**: What is the launch strategy to achieve critical mass of data before going public? Do we seed with historical data? Do we partner with existing communities?

- **Legal Advisor**: If we take referral fees from firms we rate, how do we structure this to maintain actual and perceived neutrality? Is a Chinese wall approach sufficient?

---

## 10. Phase 1 Quality Checklist

- [x] Problem statement is specific and falsifiable — "Traders lose $500-$3,000/year on unreliable prop firms due to information asymmetry"
- [x] Value proposition passes "so what?" test 3 levels deep
- [x] Competitive analysis includes 7 existing solutions with honest assessment
- [x] Market sizing uses bottom-up methodology with comparable benchmarks
- [x] 10 critical assumptions identified and classified
- [x] Open questions are specific and directed to named agents
