# Domain Validation Report — Phase 2: Verification & Incentive Design

**Version**: 1.0
**Author**: Prop Firm Domain Expert
**Phase**: 2 (Verification & Incentive Design)
**Date**: 2026-02-23

---

## 1. Rule Engine Feasibility Assessment

### Can LLM-Assisted Extraction Normalize Rules Across 50-100 Firms?

**Short answer: Yes, but with significant caveats that the technical architecture underestimates.**

The Systems Architect's LLM-assisted extraction pipeline (ADR-004) is the right approach. Manual normalization for 50-100 firms is unsustainable, and fully automated extraction is too risky for a trust platform. The human-in-the-loop model is correct. However, the 70-80% auto-extraction accuracy estimate is optimistic for prop firm rules specifically, and here is why.

#### Rule Standardization Landscape

Prop firm rules fall into three tiers of extraction difficulty:

| Tier | Rule Type | Examples | % of Firms Using Standard Format | LLM Extraction Accuracy (Estimated) |
|---|---|---|---|---|
| **Tier A — Standardized** | Numeric rules with industry-standard terminology | Max daily loss %, total drawdown %, profit split %, challenge fee, minimum trading days | 70-80% | 85-90% |
| **Tier B — Semi-Standard** | Rules with standard concepts but firm-specific implementation details | Trailing drawdown (real-time vs. EOD vs. balance-based — at least 4 variants in active use), news trading restrictions (blackout windows vary from 2 min to 30 min, some use specific event calendars), consistency rules (various definitions of "consistent" trading) | 40-60% | 50-65% |
| **Tier C — Idiosyncratic** | Firm-specific rules with no industry standard, often buried in FAQ pages or terms of service | Copy trading policies, EA/bot restrictions (some firms ban specific EAs by name), maximum position duration, lot size scaling rules, "expert review" clauses (where the firm reserves discretion to deny payouts based on subjective trading pattern evaluation), inactivity clauses, scaling plan conditions | 10-20% | 30-40% |

**The critical problem is Tier B.** Trailing drawdown alone has at least four distinct implementations across major firms:

1. **Static drawdown from initial balance** (e.g., FTMO's original model): Max drawdown calculated from the starting balance, does not trail up.
2. **Trailing drawdown from highest balance** (e.g., many newer firms): The drawdown limit moves up as account equity reaches new highs, but never moves down.
3. **Trailing drawdown from highest equity, EOD lock** (e.g., some firms only update the trailing level at end of day): Intraday spikes don't move the trailing level, but the EOD close does.
4. **Trailing drawdown from highest equity, real-time** (e.g., aggressive firms): The trailing level moves in real-time during the session. A spike to +$500 followed by a pullback to -$400 would trigger the drawdown if the trail has moved.

An LLM reading the rule text "maximum trailing drawdown of 5%" cannot reliably distinguish between these four variants without significant contextual analysis. Many firms do not specify the variant clearly in their rules text — they describe the mechanism in different sections, sometimes inconsistently, or rely on FAQ clarifications that are separate from the main rules page.

**Practical implication**: The 70-80% auto-fill estimate is realistic for Tier A fields. For Tier B fields, expect 50-65% accuracy. For Tier C fields, the LLM is essentially guessing. The human review queue will catch 30-40% of extracted rules, not 20-30% as estimated. This means the content operations burden is higher than the architecture assumes.

#### How Often Do Firms Change Rules?

| Change Type | Frequency | Impact on Pipeline |
|---|---|---|
| **Minor adjustments** (challenge fee changes, profit split tweaks) | Monthly for top 20 firms, quarterly for others | Tier A — LLM handles well |
| **Material rule changes** (drawdown type change, new restriction categories) | 2-4 times per year per firm | Tier B/C — requires human review and potentially community input |
| **Complete rule overhauls** (new challenge structure, new phases, new pricing tiers) | Annually for ~10-15% of firms; often around product relaunches | Full re-extraction required |
| **Stealth changes** (rules changed without announcement, contradicting previous version) | 1-2 firms per quarter in recent history | **This is the highest-value detection for PropVerify** — automated diff detection + community confirmation is the "killer app" for the rule engine |

The daily scraping cadence is appropriate. The LLM diff-based review (only review changed fields) is the right approach for ongoing maintenance. The highest risk is stealth changes — firms that change rules without updating their rules page, or that enforce rules differently from the written version. PropVerify's community layer (Day Two) is the only way to detect this. The rule engine alone cannot solve enforcement discrepancies.

#### Automation vs. Human Editorial Judgment

| Aspect | Can Be Automated | Requires Human Judgment |
|---|---|---|
| Identifying that a rule exists | Yes | |
| Extracting numeric values (5%, $200K, 30 days) | Yes | |
| Classifying rule type (drawdown, profit split, etc.) | Mostly yes | Sometimes (firm-specific categories) |
| Determining drawdown variant (static vs. trailing vs. EOD) | | Yes — often ambiguous |
| Assessing rule clarity (is this rule unambiguous?) | | Yes — editorial judgment |
| Detecting contradictions between rules page and FAQ | | Yes — requires cross-referencing |
| Identifying "hidden" rules (buried in ToS, not on rules page) | | Yes — requires domain expertise |
| Scoring rule fairness / reasonableness | | Yes — editorial, and potentially controversial |

**Bottom line**: Approximately 60% of the rule normalization work can be automated with LLM assistance. The remaining 40% requires human editorial judgment, particularly for Tier B ambiguities and Tier C idiosyncratic rules. The architecture's estimate of "3-4x faster than fully manual" is realistic for the first pass, but the ongoing human review burden for 100 firms will require at least 0.5-1 FTE of content operations.

### Recommendation

The rule engine is feasible and differentiated. No competitor currently normalizes rules at this level of granularity. However, the architecture should:

1. **Budget for 1 FTE content operations from launch**, not fractional staff time. The LLM reduces the work per firm, but 50-100 firms with ongoing changes still require dedicated editorial capacity.
2. **Prioritize trailing drawdown variant detection as a feature highlight.** This is the single most confusing rule for traders and the area where PropVerify can demonstrate the most immediate value.
3. **Add a "Rule Ambiguity" flag to the UI.** When a firm's rules are unclear or when PropVerify's interpretation may differ from the firm's enforcement, display this prominently. This builds trust by being honest about limitations.
4. **Plan for community correction from Day One, not Day Two.** Even without verified payout data, allow registered users to flag rule interpretations they believe are incorrect. This crowd-sources the hardest editorial judgments.

---

## 2. Verification Mechanism Reality Check

### Evidence Tier Realism

| Evidence Tier | Incentive Designer's Design | Reality Check | Feasibility |
|---|---|---|---|
| **Tier 1 — Self-Reported** (0.2x weight) | Text-only claim, no evidence | This is how 90% of prop firm discussions happen today — Discord messages, Reddit posts, tweets. PropVerify is formalizing what already exists. | **Highly feasible.** Low barrier to entry. Risk: noise. The 0.2x weighting is appropriate. |
| **Tier 2 — Screenshot-Verified** (0.5x weight) | Platform dashboard screenshot or email confirmation | Traders routinely screenshot their dashboards and post them on social media already. This is natural behavior in the community. | **Feasible.** The 0.5x weight is appropriate given the ease of fabrication. The Security Specialist's concern about AI-generated screenshots is valid — within 12 months, screenshot verification will be nearly worthless as a fraud-resistant signal. |
| **Tier 3 — Document-Verified** (1.0x weight) | Bank statement or official firm withdrawal confirmation | Traders do share bank statements in private communities as proof, but usually only with trusted individuals. Uploading to a platform requires significant trust. Bank statement formats vary enormously by country and institution, especially in emerging markets. | **Feasible but with friction.** Expect lower submission rates than screenshots. The 1.0x weight is appropriate — bank statements are meaningfully harder to fake than screenshots (though not impossible). |
| **Tier 4 — API/Crypto-Verified** (2.0x weight) | OAuth connection to cTrader/MetaApi, or blockchain TX verification | This is the gold standard but has severe platform coverage limitations. See detailed analysis below. | **Partially feasible.** The 2.0x weight is appropriate for the data quality, but the coverage will be limited. |

### API Verification: Platform Coverage Reality

This is where the technical architecture's optimism collides with industry reality.

| Platform | API Availability | Prop Firm Usage | PropVerify Integration Feasibility |
|---|---|---|---|
| **cTrader** (via cTrader Open API) | Full API with OAuth 2.0. Account history, positions, balance — all accessible with trader consent. Well-documented. | Used by ~25-30% of major prop firms (Funded Next, FundedBull, The5%ers on cTrader, etc.). Growing adoption post-MetaQuotes crackdown. | **High.** This is the most integration-ready platform. cTrader Open API is designed for third-party access. PropVerify should prioritize this integration. |
| **MetaTrader 4/5** (via MetaApi or similar) | MetaApi provides third-party API access to MT4/MT5 accounts. Requires the trader to connect their account to MetaApi's service. | Used by ~60-65% of prop firms. MT5 is dominant. | **Medium.** MetaApi works but adds a dependency on a third-party service (MetaApi itself). MetaQuotes has historically been hostile to third-party integrations — they shut down prop firms in 2023 for MetaTrader license violations. MetaApi could face similar pressure. The technical architecture correctly flags this as risk T4. |
| **DXtrade** | No public API for external third-party integration. DXtrade is a white-label platform; each firm's instance is separately configured. | Used by ~15-20% of firms, growing. Many firms that lost MT4/MT5 access moved to DXtrade. | **Low.** No programmatic access path for PropVerify. Would require per-firm cooperation, which is a Day Two+ requirement. |
| **Match-Trader** | Limited API. Primarily designed for firm-side operations, not trader-side data export. | Used by ~5-10% of firms, growing as a DXtrade alternative. | **Low.** Same limitation as DXtrade. |
| **Custom/Proprietary platforms** | No external API access. | ~5% of firms use proprietary platforms. | **None.** Only screenshot/document verification is possible. |

**Net coverage for API-based verification**: ~25-30% of firms via cTrader natively, plus ~40-50% via MetaApi for MT4/MT5 with a third-party dependency risk. Total API-verifiable coverage: **65-80% of firms by platform, but only for traders who are willing to grant OAuth access.** Based on comparable API-consent flows (e.g., Plaid for banking), expect 15-25% of eligible traders to actually connect their accounts. This means API-verified data will represent a small minority of total submissions for at least the first 12 months.

#### Crypto/Blockchain Payout Verification

~15-20% of prop firm payouts are now made in cryptocurrency (primarily USDT, some Bitcoin). Firms like Funded Next, Nova Funding, and several others offer crypto payouts. Blockchain verification is straightforward (transaction hash + wallet address + amount), immutable, and fraud-resistant. This is an underrated verification channel.

**Recommendation**: The architecture should prioritize blockchain TX verification alongside cTrader API as the two highest-quality, lowest-friction verification channels. These two paths can cover a meaningful percentage of payouts without screenshot dependency.

### How Do Traders Currently Prove Payouts?

This is critical context for designing the submission UX:

| Method | Where It Happens | Frequency | PropVerify Equivalent |
|---|---|---|---|
| **Dashboard screenshot posted to Discord/Twitter** | Public communities, social media | Very common — this is the primary "proof" mechanism today | Tier 2 (Screenshot-Verified) |
| **Bank transfer confirmation shared in DM** | Private messages, closed Discord channels | Common among trusted community members | Tier 3 (Document-Verified) |
| **Video screen recording of payout process** | YouTube, TikTok (often by influencers) | Growing — used for content creation and proof simultaneously | Not directly mapped — could be a high-confidence Tier 2 variant |
| **Public firm dashboard statistics** | Firm websites (some firms publish payout stats pages) | Rare but growing — FTMO, Funded Next publish some data | Tier 1 (Self-Reported) from the firm side, useful for cross-referencing |
| **Blockchain transaction hash shared publicly** | Twitter, Discord, community channels | Growing with crypto payouts | Tier 4 (API/Crypto-Verified) |
| **Word of mouth / reputation** | Discord servers, Telegram groups | Still the dominant trust mechanism | Not directly capturable — PropVerify replaces this with structured data |

**Key insight**: Traders are already sharing payout proof publicly. PropVerify is not asking them to do something they don't already do — it's asking them to do it in a structured, verifiable way on a specific platform. The behavioral change is smaller than it appears. The cold start challenge is about platform awareness, not behavioral resistance.

---

## 3. Trust Score Weight Validation

### Are the Weights Aligned with Trader Priorities?

The Incentive Designer's Day Two weights:

| Component | Proposed Weight | What Traders Actually Care About | Domain Assessment |
|---|---|---|---|
| **Payout Reliability** | 35% | **This is the #1 concern by a wide margin.** "Do they actually pay?" is the first and most important question every trader asks. In community surveys and forum discussions, payout reliability dwarfs all other factors. | **Should be higher: 40-45%.** The split into Payout Reliability (35%) + Payout Speed (10%) is logical, but the combined payout-related weight (45%) is about right. I would keep Payout Reliability at 40% and Payout Speed at 10% for a total of 50% payout-related. |
| **Rule Clarity** | 20% | Traders care about rule clarity primarily as it relates to payout risk — unclear rules lead to denied payouts. Rule clarity is a means, not an end. However, rule clarity during the evaluation/challenge phase is also important because unclear rules waste money (you lose a challenge due to a rule you didn't understand). | **Appropriate at 20%.** This is a reasonable weight. Traders care about rules, but primarily instrumentally — they care because unclear rules lead to payout denials. |
| **Operational Stability** | 20% | Traders care about this in a binary way: "Is this firm going to disappear with my money?" After the MFF (MyForexFunds) collapse in 2023, operational stability became a top concern, especially among veteran traders. | **Appropriate at 20%.** This captures the "will they still be here in 6 months" concern. However, the weight should increase in bear markets when firm collapses become more common. Consider dynamic adjustment based on industry conditions. |
| **Payout Speed** | 10% | Traders care about payout speed more than 10% suggests, but the variance in acceptable payout times is large. 2-5 business days is "good," 5-10 is "acceptable," 10+ is a warning sign. Speed matters most when it is slow (negative signal) rather than when it is fast (mild positive). | **Appropriate at 10%.** As a standalone component, 10% is reasonable. Payout speed is a moderate signal — traders care more about getting paid at all than about getting paid in 2 days vs. 5 days. |
| **Community Rating** | 10% | Traders are deeply skeptical of community ratings because they know how easily reviews are gamed (both positively by firms and negatively by competitors). However, community consensus is still the primary decision input for most traders — they just don't trust any single source. | **Appropriate at 10%.** Community rating should decrease as verified payout data increases. The adaptive weight structure (declining from 25% in Day One to 10% in Day Two) correctly reflects this. |
| **Support & Communication** | 5% | Traders care about support quality primarily during the payout process. Pre-payout, support is a minor concern. Post-payout denial, support quality becomes critical. This is highly correlated with payout reliability — firms with good payout reliability tend to have good support, and vice versa. | **Should be 5-10%.** 5% is low but defensible. The correlation with payout reliability means this component may be partially redundant. |

### Trader-Prioritized Weights (Domain Expert's Recommendation)

If I were building this score to match how traders actually evaluate firms, the weights would be:

| Component | Recommended Weight | Rationale |
|---|---|---|
| Payout Reliability | 40% | The primary trust signal. Non-negotiable #1 factor. |
| Rule Clarity | 20% | Important instrumentally — unclear rules lead to denied payouts and wasted challenges. |
| Operational Stability | 20% | Binary concern: "will they still exist?" Higher importance post-MFF collapse. |
| Payout Speed | 10% | Meaningful but secondary to reliability. |
| Community Rating | 5% | Low weight reflects that verified data supersedes community opinion. |
| Support & Communication | 5% | Correlated with payout reliability; low independent signal value. |

**Net assessment**: The proposed weights are close to correct. The main adjustment I would make is shifting 5% from Community Rating to Payout Reliability (40% instead of 35%, Community Rating at 5% instead of 10%). The reasoning: by the time a firm has 50+ Tier 3+ payout reports (Day Two threshold), the verified payout data IS the community signal — it's just structured and verified rather than anecdotal. Keeping Community Rating at 10% double-counts the same underlying information.

### Missing Dimension: Geographic Reliability

One dimension absent from the score that traders care deeply about: **geographic payout reliability.** A firm might have 95% payout success for EU/US traders and 60% for African traders. This is a real and widespread pattern. The architecture acknowledges this ("geo-disaggregated display") but it is not a weighted component.

**Recommendation**: Do not add a separate "Geographic Reliability" weight. Instead, ensure that Payout Reliability is COMPUTED per-region and that the per-region scores are prominently displayed. A single global payout reliability score masks critical information for emerging market traders.

---

## 4. Cold Start Assessment

### Is $18-35K for 600 Verified Payouts Realistic?

The cold start strategy has three channels. Here is a reality check on each:

#### Channel 1: Direct Community Outreach (Target: 300 reports, Budget: $5-10K)

**Assessment: Achievable but with significant selection bias risk.**

| Factor | Optimistic | Realistic | Pessimistic |
|---|---|---|---|
| Discord servers with active prop firm communities | 20+ | 10-15 | 5-8 |
| Active members per server willing to engage | 100+ | 30-50 | 10-20 |
| Founding Verifier recruitment rate from engaged members | 20%+ | 5-10% | 2-5% |
| Reports per Founding Verifier | 6+ | 3-4 | 1-2 |
| **Total reports** | **600+** | **150-300** | **30-80** |

Key communities to target:

1. **r/FundedTraders** (~25K members, moderately active): Strong existing payout-sharing culture. Skeptical audience. Moderators would need to be convinced of PropVerify's neutrality.
2. **r/PropTrading** (~15K members): More experienced traders. Higher quality data but lower volume.
3. **The Trading Pit Discord** / **Lux Trading Firm Discord** / **FTMO community channels**: Firm-specific communities. Valuable but access may be controlled by the firm.
4. **African prop trading communities** (Naija Funded Traders on Telegram, African Prop Traders on Discord): Critical for emerging market representation. Very active, deeply skeptical, and highly motivated to contribute negative data.
5. **PropFirmMatch community/forums**: May or may not be accessible depending on competitive dynamics.

**Critical risk**: Selection bias. Burned veterans (Kofi persona) are disproportionately motivated to contribute. Early data will skew negative. The Incentive Designer acknowledges this ("explicitly ask for both positive and negative payout experiences") but in practice, positive experiences are harder to recruit because satisfied traders have less motivation to participate.

**Mitigation**: Frame the Founding Verifier pitch around "build your verified track record" rather than "warn others." This appeals to the Marcus persona (positive payout history) as well as the Kofi persona (negative experience).

**Budget assessment**: $5-10K for community outreach is tight but feasible. The primary cost is staff time for Discord engagement, which requires someone who speaks the language of the prop trading community authentically. Hiring a community manager with existing credibility in prop trading spaces is more valuable than ad spend.

#### Channel 2: Influencer Partnerships (Target: 150 reports, Budget: $3-5K)

**Assessment: Risky. Influencer alignment is harder than the plan assumes.**

The prop trading influencer ecosystem has a specific problem: **the most popular influencers are monetized through firm affiliate deals.** Promoting PropVerify (a transparency platform) directly threatens their affiliate income.

| Influencer Type | Alignment with PropVerify | Availability | Audience Quality |
|---|---|---|---|
| **Pure affiliate promoters** (e.g., "Use my code for 20% off FTMO") | Adversarial | N/A | N/A |
| **Transparent affiliates** (disclose affiliate relationship, provide genuine reviews) | Cautiously aligned | 5-10 major channels | Medium — audience includes both evaluators and experienced traders |
| **Non-affiliate educators** (trading education, not firm promotion) | Aligned | 3-5 major channels | High — audience is serious about learning |
| **Community leaders** (Discord/Telegram admins with organic authority) | Highly aligned | 10-15 across key geographies | Very high — trusted by their communities |
| **"Payout flex" influencers** (primarily post payout screenshots for social proof) | Strongly aligned | 20-30 on Twitter/X and TikTok | Medium — audience is aspirational |

**Recommendation**: Deprioritize YouTube influencers (too expensive, often affiliate-compromised). Instead, target:

1. **"Payout flex" influencers on Twitter/X**: These accounts already post payout screenshots publicly. Asking them to submit those same screenshots to PropVerify is a minimal behavioral change. 20-30 micro-influencers (1K-20K followers) are more valuable than 1-2 large channels.
2. **African community leaders**: Several high-credibility Telegram/Discord admins in Nigeria, Kenya, and Ghana have organic followings built on genuine payout documentation. They are NOT affiliate-funded. These are the ideal early partners.
3. **Non-affiliate YouTube educators**: Channels like "The Trading Geek," "Funded Trader Resources" — educators who are trusted because they DON'T do affiliate deals.

**Budget assessment**: $3-5K is appropriate if no cash is exchanged with influencers (only status badges and early access). The cost is staff time for relationship building.

#### Channel 3: Landing Page + Paid Social (Target: 150 reports, Budget: $10-20K)

**Assessment: This is where the plan is weakest.**

| Metric | Industry Benchmark for Prop Firm Ads | Estimated for PropVerify |
|---|---|---|
| CPC (cost per click) on social media targeting prop traders | $1.50-$4.00 (Facebook/Instagram), $0.30-$0.80 (Twitter/X) | $2.00-$3.50 blended |
| Landing page conversion rate (visitor to account registration) | 5-15% for prop firm offers | 3-8% for a data submission CTA (lower — no immediate tangible value) |
| Registration to submission conversion rate | N/A (no comparable) | 5-15% (estimated — significant friction in uploading evidence) |
| **Cost per verified submission** | N/A | **$80-$250 per submission** |
| **Submissions from $10-20K spend** | N/A | **40-250** |

**The math is challenging.** At $80-$250 per verified submission, $10-20K produces 40-250 reports — potentially falling short of the 150 target. This channel is the most expensive per report and the least predictable.

**Recommendation**: Reduce the paid social budget to $5-10K. Redirect the remaining $5-10K to:

1. **Paid community placements** (sponsored posts in prop trading Discord servers, Reddit AMAs, Telegram group partnerships): $1-3 per engaged view vs. $2-3.50 per click on social media. The audience is more targeted and more likely to have payout data to submit.
2. **Crypto community crossover**: Target crypto prop firm communities specifically (Breakout, Bulenox, etc.) where blockchain-verified payouts require zero document upload friction.

### Revised Cold Start Budget

| Channel | Revised Budget | Expected Reports | Cost per Report |
|---|---|---|---|
| Community outreach (Discord/Reddit/Telegram) | $8,000-$12,000 | 200-300 | $30-$60 |
| Influencer partnerships (micro-influencers + community leaders) | $3,000-$5,000 | 100-150 | $25-$50 |
| Landing page + paid social | $5,000-$10,000 | 80-150 | $50-$125 |
| Crypto payout-specific outreach | $2,000-$3,000 | 50-100 | $25-$40 |
| **Total** | **$18,000-$30,000** | **430-700** | **$35-$70** |

The total budget is similar ($18-30K vs. $18-35K) but the allocation shifts toward higher-conversion, lower-cost channels. The 600-report target is achievable in the realistic case but tight.

### The Real Cold Start Risk

The budget and channel strategy are secondary concerns. The primary cold start risk is **data distribution, not data volume.** 600 reports total is meaningless if 400 of them are about FTMO (the most popular firm) and 200 are split across 5 firms. PropVerify needs data coverage across at least 15-20 firms to be useful.

**Recommendation**: Set explicit per-firm targets in the cold start strategy. Target: at least 20 reports for each of the top 20 firms by market share. This means actively recruiting submitters who have traded with specific underrepresented firms, not just maximizing total volume.

---

## 5. Industry-Specific Concerns

### Concern 1: The "Expert Review" Clause Problem

Many prop firms include clauses in their terms of service that give the firm discretion to deny payouts based on subjective evaluation of trading patterns. Common formulations:

- "We reserve the right to deny payouts if trading activity is deemed inconsistent with genuine market trading."
- "Accounts flagged by our risk team for further review may experience payout delays."
- "Trading patterns that exploit challenge-specific conditions may result in account termination."

These clauses are the #1 source of payout disputes in the industry. They allow firms to deny payouts for reasons that are difficult to challenge — the trader followed all written rules but the firm invokes a subjective clause.

**Impact on PropVerify**: The trust score algorithm captures payout denial rates (Payout Reliability component) and rule clarity (Rule Clarity component). But it does NOT explicitly model the "discretionary denial" risk. A firm could have clear written rules, a decent payout rate on small accounts, and still routinely deny large payouts using subjective clauses.

**Recommendation**: Add a "Discretionary Risk" flag to the firm profile. Track the ratio of denials attributed to objective rule violations vs. subjective firm judgment. Display this to users. This is a harder data collection problem (requires denied traders to specify the reason for denial) but it is the single most valuable signal for the Kofi persona.

### Concern 2: The "Scaling Plan" Complication

Most prop firms operate a multi-phase evaluation process (Challenge Phase 1, Challenge Phase 2, Funded Account, Scaling Plan). Payout data is only relevant for the Funded Account phase. But a firm can have a high pass rate on challenges (making them look good) while having aggressive denial rates on funded accounts (where the real money is).

PropVerify's data model captures payouts from funded accounts, which is correct. But the user experience needs to clearly separate challenge pass rates (which are public data from the firm) from funded account payout rates (which require verification). Users will conflate the two.

**Recommendation**: Explicitly label PropVerify's trust score as a "Funded Account Trust Score" — it does NOT cover the challenge phase. Add a separate section for challenge rules and pass rate data (public, unverified) clearly marked as "Firm-Reported."

### Concern 3: Platform Risk is Under-Weighted

The MetaQuotes crackdown of 2023-2024 (where MetaQuotes pulled licenses from firms operating funded trader programs on MT4/MT5) was the most disruptive industry event in recent memory. It forced dozens of firms to migrate platforms, caused payout freezes, and triggered several firm collapses.

The Operational Stability component includes "platform diversity" as a signal, but at only 20% weight (and platform diversity is one of several factors within that 20%), the actual influence on the trust score is small — perhaps 2-4% of the total.

**Impact**: A firm running exclusively on MT5 with no backup platform is significantly more vulnerable to a MetaQuotes policy change than a firm on cTrader + DXtrade. This risk difference should be more visible to traders.

**Recommendation**: Rather than increasing the Operational Stability weight (which would distort other signals), add a prominent "Platform Risk" indicator as a separate UI element on the firm profile. Binary: "Single Platform" (yellow flag) vs. "Multi-Platform" (no flag). This is an informational signal, not a score input, which avoids gaming the trust score through platform diversification that doesn't actually improve payout reliability.

### Concern 4: The Profit Split Illusion

The incentive design assumes traders prioritize payout reliability above all else. This is true for experienced traders, but newcomers (Jessica persona) are heavily influenced by profit split percentages. A firm offering 90% profit split with poor payout reliability will attract more newcomers than a firm with 80% profit split and excellent reliability.

PropVerify's trust score correctly weights payout reliability over profit split terms. But if the comparison tool leads with profit split in the side-by-side view (as traders expect), the trust score may be visually secondary to the profit split headline.

**Recommendation**: The UX for the comparison tool should lead with trust score, not profit split. Profit split should be displayed alongside an "effective payout rate" metric: (profit split %) x (payout success rate %) = effective expected return. A firm with 90% split and 70% payout rate has a 63% effective return. A firm with 80% split and 95% payout rate has a 76% effective return. This reframes the comparison in terms that experienced and newcomer traders both understand.

### Concern 5: Copy Trading and EA Policies — A Verification Blind Spot

An increasing number of funded traders use Expert Advisors (EAs/bots) or copy trading services. Some firms allow this, some restrict it, and some have ambiguous policies. When a firm denies a payout due to "prohibited trading activity" and the trader was using an EA, the denial may be legitimate or may be a pretextual use of discretionary clauses.

PropVerify's payout verification captures the binary outcome (paid vs. denied) but not the trading method used. This creates a blind spot: a firm that denies EA users at a high rate but pays manual traders reliably would have a mixed payout rate that obscures the real pattern.

**Recommendation**: When traders submit payout reports, include an optional field: "Trading method used" (Manual, EA/Bot, Copy Trading, Signal Service). Over time, this enables per-method payout reliability analysis — a unique and extremely valuable data point that no competitor tracks.

### Concern 6: The B2B Revenue Ceiling

The Incentive Designer and Phase 1 analysis assume 30-120 prop firms will pay $2K-$100K/year for analytics and verification services. Based on industry economics, this ceiling may be lower than projected.

Key reality check:

- The **top 20 firms** (FTMO, Funded Next, The5%ers, Topstep, etc.) have marketing budgets that could support $10K-$100K/year for PropVerify. They are also the firms most likely to cooperate because they have genuine competitive advantages in payout reliability.
- The **middle tier** (firms ranked 20-80 by market share) have much tighter margins. Challenge fee revenue for a mid-tier firm is $500K-$3M/year. Spending $5K-$25K on PropVerify (1-5% of revenue) is feasible but not trivial.
- The **long tail** (firms ranked 80+) are unlikely to pay more than $1K-$2K/year, if anything. Many are too small, too new, or too adversarial.

**Realistic B2B customer count by Year 3**:

| Tier | Count | Avg. Revenue | Total |
|---|---|---|---|
| Top 20 (enterprise) | 8-12 | $25K-$50K | $200K-$600K |
| Mid-tier (standard) | 15-30 | $5K-$15K | $75K-$450K |
| Long tail (basic) | 20-40 | $1K-$3K | $20K-$120K |
| **Total** | **43-82** | | **$295K-$1.17M** |

This is below the Phase 1 base case B2B projection ($2.8M Year 3). The gap is significant and means PropVerify likely needs to be viable on B2C revenue alone, with B2B as upside.

---

## 6. Competitive Assessment Update

### PropFirmMatch

**Threat Level: HIGH (unchanged)**

PropFirmMatch remains the most dangerous near-term competitor. Key developments to monitor:

- They have **6,000+ reviews** and strong SEO positioning. Adding a basic verification layer (even screenshot-only) on top of their existing review infrastructure would be relatively straightforward for them.
- Their data collection is affiliate-funded, which creates the same conflict-of-interest PropVerify is designed to avoid. But traders may not care about the conflict if PropFirmMatch adds verification features first.
- **PropVerify's differentiation**: Standardized rule normalization (PropFirmMatch shows rules but doesn't normalize them for comparison) and multi-source verification (API + document + community vs. reviews only). These are structural advantages, but they take longer to build.

### TheTrustedProp

**Threat Level: HIGH (unchanged)**

TheTrustedProp already positions itself as the "neutral" prop firm evaluator. Their "trust badges" are editorial (awarded by their team) rather than data-driven. If they move toward community-verified payout data, they could combine their editorial authority with verification features.

- **PropVerify's differentiation**: Algorithmic trust scores with published methodology vs. editorial trust badges. This is a real differentiation — but it requires PropVerify to prove the algorithm is better than editorial judgment, which takes data volume.

### VeritasChain (VCP)

**Threat Level: MEDIUM (long-term, unchanged)**

VeritasChain's blockchain-based verification is technically interesting but remains pre-revenue and pre-adoption. The prop firm industry is not blockchain-native, and traders are not going to adopt a blockchain-based verification system unless it provides tangible benefits over simpler alternatives.

- **PropVerify's approach**: The architecture correctly treats blockchain as one verification channel (Tier 4 for crypto payouts) rather than the entire platform architecture. This is pragmatic.

### New Competitive Signal: FTMO + OANDA

FTMO's acquisition by OANDA (a regulated forex broker) is the most significant industry development for PropVerify's competitive positioning. A regulated broker operating a prop firm program could:

1. **Publish audited payout data voluntarily** — reducing the need for third-party verification of FTMO specifically.
2. **Set a transparency standard** that other firms feel pressured to match — which INCREASES the need for a neutral comparator like PropVerify.
3. **Create a regulatory precedent** — if OANDA subjects FTMO to regulated reporting requirements, regulators may extend similar requirements to other firms.

**Net impact**: FTMO/OANDA is a mild positive for PropVerify. If the largest firm becomes transparent, it validates the transparency thesis and pressures other firms to either match or face scrutiny. PropVerify becomes the tool that measures whether other firms match the FTMO/OANDA standard.

### New Entrant Risk: Firm-Operated Verification

The most dangerous competitive scenario is not another startup — it is **multiple large firms cooperating to create an industry-run verification body**, similar to how exchanges have self-regulatory organizations. If FTMO, Funded Next, and The5%ers jointly launched a "Prop Firm Standards Board," it would have instant credibility and data access that PropVerify cannot match.

**Assessment**: This is unlikely in the near term (firms are competitors and unlikely to cooperate) but becomes more likely if regulatory pressure increases. PropVerify should position itself as the neutral third party that could serve as or collaborate with such a standards body rather than being displaced by one.

---

## 7. Summary: Top Domain Concerns

### Domain Concern #1: API Verification Coverage Will Be Limited for Years

The architecture relies on API-based verification (Tier 4) as the "gold standard" and the destination beyond the screenshot bridge. In reality, API coverage will remain limited to ~30% of firms (cTrader) plus a fragile MetaApi dependency for another 40-50%. DXtrade, Match-Trader, and proprietary platforms have no third-party API path. This means screenshots and bank documents will remain the primary evidence type for a significant portion of the market for at least 2-3 years — not 12 months as the architecture implies.

**Impact**: The evidence integrity problem flagged by the Security Specialist is more persistent than the roadmap assumes. The tiered confidence system is correct, but PropVerify should not plan for API verification to "replace" screenshots by Day Two + 6 months.

### Domain Concern #2: Cold Start Data Distribution > Data Volume

The cold start strategy targets 600 reports but does not enforce distribution across firms. If 400/600 reports are about 3-5 popular firms, PropVerify launches with meaningful data for a handful of firms and "Insufficient Data" labels for the rest. This makes the platform look empty for most firms.

**Impact**: Newcomers (Jessica) searching for a specific firm that is NOT in the top 5 will see "No Data" and leave. The Day One rule comparison engine mitigates this (rules are available for all firms), but the verification layer — which is the differentiated product — will appear empty.

### Domain Concern #3: The Trust Score Requires Per-Region Granularity

A single global trust score per firm hides the most important pattern in the industry: geographic discrimination in payout processing. Firms that pay EU/US traders reliably and delay or deny African/Asian trader payouts are a common and documented problem. PropVerify's value proposition for the Kofi persona (burned veteran in an emerging market) depends on surfacing this data.

**Impact**: If the trust score is global-only, PropVerify is less useful than community Discord channels for the audience segment it most needs to serve (emerging market traders).

---

*Domain Validation Report v1.0 — Prop Firm Domain Expert. Phase 2: Verification & Incentive Design.*
