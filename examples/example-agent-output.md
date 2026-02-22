# Example Agent Output: Domain Expert — Phase 1

This demonstrates the expected depth, specificity, and structure of an agent's output. This example shows the Domain Expert contributing to Phase 1 (Vision & Problem Framing) for a hypothetical decentralized prop firm verification platform.

---

# Domain Analysis: Prop Firm Industry

## Industry Landscape

The proprietary trading firm industry has undergone a fundamental shift over the past 5 years. What was once a niche institutional practice — firms allocating capital to skilled traders — has become a massive retail-facing industry built on "funded trader programs." These programs allow retail traders to prove their skill through simulated trading challenges and, upon passing, trade with the firm's capital for a profit split.

The industry is currently at an inflection point:
- **Rapid growth**: The funded trader market has grown from ~$500M to an estimated $2-3B in annual challenge fee revenue since 2020
- **Trust crisis**: Several high-profile firms have collapsed or been accused of never placing real trades (MyForexFunds regulatory shutdown in 2023, multiple firms ceasing payouts)
- **Regulatory awakening**: Regulators in multiple jurisdictions are beginning to scrutinize the model, particularly around whether challenge fees constitute investment contracts
- **Platform consolidation**: MetaQuotes has restricted prop firm access to MetaTrader, forcing infrastructure changes across the industry

## Business Model Analysis

| Revenue Stream | Typical Range | Notes |
|---|---|---|
| Challenge fees | $50-$1,000 per challenge | Primary revenue; 85-95% of challengers fail |
| Recurring reset/retry fees | $30-$500 | Significant recurring revenue from repeat attempts |
| Spread markup / commissions | 0.5-2 pips additional | Often hidden from traders; varies by firm |
| Failed challenge retention | 100% of fee | The core profit mechanism for most firms |
| Payout offset | 10-30% of profits | Firms on B-book model profit from trader losses |

### Unit Economics

| Metric | Industry Benchmark | Notes |
|---|---|---|
| Challenge pass rate | 5-12% | Varies by rule strictness; FTMO reports ~10% |
| Phase 1 → Phase 2 conversion | 15-25% | Many programs have multi-phase evaluation |
| Funded → First payout | 30-50% of funded traders | Many funded traders blow the account before payout |
| Average challenge fee | $300-$500 | For $100K account size |
| Average payout (when paid) | $1,500-$5,000 | Highly skewed distribution; few large payouts |
| CAC (paid channels) | $50-$150 | Heavily reliant on affiliate/influencer marketing |
| LTV per customer | $400-$800 | Including repeat purchases across failures |

**Key insight**: The dominant business model is profitable primarily because most traders fail. This creates a structural tension — the firm profits from failure but must maintain the perception that success is achievable to attract customers.

## Competitive Landscape

| Competitor | Strengths | Weaknesses | Market Position |
|---|---|---|---|
| **FTMO** | Brand trust, first-mover, transparent payouts, $200M+ paid out | Higher prices, conservative rules, slow innovation | Market leader, ~25% market share |
| **Funded Next** | Aggressive pricing, flexible models, rapid growth | Trust concerns, rule clarity issues, newer brand | Fast-growing challenger |
| **TopStep** | Futures-focused niche, regulated US entity, established brand | Limited to futures, higher CAC, older platform | Niche leader (futures) |
| **The5ers** | Instant funding option, scaling plan, established | Higher entry cost, limited instruments | Premium segment |
| **True Forex Funds** | Competitive pricing, good community | Payout delays reported, limited track record | Mid-market |

### White Space Identification

Genuine white space exists in:
1. **Verification transparency**: No firm currently offers cryptographically verifiable proof that trades are executed on live markets. This is the industry's biggest trust gap.
2. **Decentralized evaluation**: All current firms are centralized — they set and adjudicate their own rules. A system where evaluation is transparent and verifiable would be structurally differentiated.
3. **Trader reputation portability**: Traders have no way to carry their verified track record between firms. A portable reputation system would be genuinely new.
4. **Community governance**: No firm gives its trader community any voice in rule design or dispute resolution.

## Trader Segment Analysis

| Segment | Est. Size | Primary Need | Underserved? | Notes |
|---|---|---|---|---|
| Aspiring retail forex traders | 2-3M globally | Affordable access to capital, skill validation | Partially | Many options exist but trust is low |
| Experienced retail traders | 500K-1M | Larger capital allocation, fair rules, reliable payouts | Yes | Best traders avoid prop firms due to trust issues |
| Professional/institutional traders | 50K-100K | Supplemental capital, flexible terms | Yes | Current programs feel "retail" to professionals |
| Algo/systematic traders | 200K-500K | API access, no manual review, automated evaluation | Yes | Most firms are designed for discretionary traders |
| Crypto traders | 1-2M | Crypto-native evaluation, 24/7 markets, DeFi integration | Yes | Very few credible crypto prop firms exist |

## Industry-Specific Risks

| Risk | Description | Precedent | Severity |
|---|---|---|---|
| Regulatory classification | Challenge fees could be classified as investment contracts | MyForexFunds shut down by Canadian regulators (2023) | High |
| MetaQuotes platform risk | MT4/MT5 access can be revoked at MetaQuotes' discretion | Multiple firms lost MT5 access in 2024 | High |
| Payout sustainability | If too many traders succeed, payout obligations may exceed revenue | Several smaller firms went insolvent in 2023-2024 | High |
| Reputation contagion | Industry scandals affect all firms, not just bad actors | MyForexFunds collapse reduced trust across all firms | Medium |
| Copy trading / signal abuse | Traders using copy services to pass challenges without real skill | Ongoing problem for all firms | Medium |
| Market condition dependency | Challenging market conditions change pass rates unpredictably | Volatile periods in 2022 created payout spikes | Medium |

## Trust & Community Assessment

The prop firm industry has a severe trust deficit. The root causes:

1. **Opaque execution**: Traders can't verify whether their trades are placed on live markets. Most evidence suggests the majority of firms operate on a B-book model (taking the opposite side of trades) at least during the evaluation phase.

2. **Rule ambiguity**: Terms of service are often vague enough to allow firms to deny payouts for technical reasons. "Hedging," "news trading," and "consistency rules" have been used as pretexts for payout denial.

3. **Asymmetric information**: Firms know their exact economics (pass rates, payout ratios, lifetime value). Traders operate on anecdote and influencer testimonials, which are often paid.

4. **Exit scam pattern**: The industry has seen multiple firms that appeared legitimate for 1-2 years, built trust through payouts, then either disappeared or changed rules to reduce payouts.

**What would build trust**:
- Third-party audited payout statistics (not self-reported)
- Verifiable trade execution proofs (on-chain or cryptographic)
- Clear, immutable rules published before challenge purchase
- Independent dispute resolution mechanism
- Transparent business model disclosure (are you B-book or A-book?)

## Market Timing

**Favorable factors**:
- Post-MyForexFunds, traders are actively seeking trustworthy alternatives
- Infrastructure for on-chain verification has matured (cheaper L2s, better oracles)
- Regulatory scrutiny is creating barriers to entry for low-quality competitors
- The MetaQuotes crackdown is forcing technical innovation, opening a window for new platforms

**Unfavorable factors**:
- Regulatory uncertainty could affect the entire industry model
- Market saturation at the low end means high CAC for undifferentiated offerings
- Trader fatigue — the community has been burned enough to be deeply skeptical of new entrants

**Assessment**: The timing is favorable for a credibly differentiated entrant, but unfavorable for a "me too" product. Differentiation must be structural (transparency, verification) not cosmetic (better UI, lower price).

## Domain-Specific Recommendations

1. **Lead with verification, not funding.** The funded trader proposition is commoditized. Verification transparency is not. Position as "the prop firm you can trust because you can verify" rather than "another funded trader program."

2. **Target experienced traders first.** Aspiring traders are cheap to acquire but have low pass rates and high support costs. Experienced traders who avoid prop firms due to trust issues represent a higher-value segment that is actively underserved.

3. **Build for algo traders.** API-first evaluation with automated, verifiable rule enforcement would be structurally differentiated and would attract the technically sophisticated segment that is hardest to game.

4. **Publish economics transparently.** Voluntarily disclosing pass rates, payout ratios, and business model details would be a radical trust signal in an industry built on opacity.

5. **Plan for regulatory change.** Structure the business to survive reclassification of challenge fees. Consider models that work under multiple regulatory scenarios.
