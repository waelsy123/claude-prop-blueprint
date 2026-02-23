# PropVerify — Assumption Register

## Critical Risk (Must Validate Before Building)

| # | Assumption | Risk | Validation Method | Phase Identified |
|---|---|---|---|---|
| A1 | Traders will submit payout verification data | HIGH | Landing page CTA; measure 5%+ submission rate | Phase 1 |
| A2 | Day One rule engine works on public data alone | HIGH | Build for 50 firms; validate with 50 traders | Phase 1 |
| A11 | Users will trust a platform that also sells to firms it rates | HIGH | User research with 20 traders | Phase 1 |
| A12 | Can accumulate 600 verified payouts pre-launch | HIGH | Pre-launch campaign; 4-6 months, $25-35K | Phase 1, revised Phase 4 |
| A14 | Cold start outreach converts at 3-8% end-to-end | HIGH | Track actual conversion during pre-launch | Phase 4 |
| A15 | B2B revenue achievable alongside trust scoring | HIGH | Interview 10 prop firm operators | Phase 1, challenged Phase 2 |

## Medium Risk (Monitor and Mitigate)

| # | Assumption | Risk | Mitigation | Phase Identified |
|---|---|---|---|---|
| A6 | PropVerify won't be classified as financial rating agency | MEDIUM | Legal review confirms non-applicability | Phase 1, resolved Phase 3 |
| A9 | Industry won't contract by >50% | MEDIUM | Adjacent market strategy (brokerage comparison) | Phase 1 |
| A10 | API verification will cover 30%+ of firms | MEDIUM | Prioritize cTrader + blockchain TX + MetaApi | Phase 1, validated Phase 2 |
| A13 | 12-18 month competitive window is sufficient | MEDIUM (revised) | 3-6 months for superficial features; 12-18 for genuine verification | Phase 1, challenged Phase 4 |
| A16 | LLM-assisted rule extraction achieves 85%+ accuracy for Tier A rules | MEDIUM | Human review catches errors; budget 1 FTE content ops | Phase 2 |
| A17 | Screenshot verification remains credible for 2+ years | MEDIUM | Tiered confidence; API as strategic goal; monitor FPR quarterly | Phase 2, challenged Phase 3 |
| A18 | Seed raise of $300-500K is obtainable | MEDIUM | Pre-revenue burn is $182-359K; tight but viable at $300K | Phase 4 |
| A19 | SEO can rank for comparison queries within 6 months | MEDIUM | Long-tail first; diversify acquisition channels | Phase 4 |

## Low Risk (Accepted)

| # | Assumption | Risk | Status | Phase |
|---|---|---|---|---|
| A3 | 10% of challenge fee spending goes to bad firms | LOW | Accepted as conservative estimate | Phase 1 |
| A4 | "Sell shovels" positioning is viable | LOW | Accepted with adjacent market contingency | Phase 1 |
| A5 | No tokens needed | LOW | Confirmed: saves $300-850K regulatory cost | Phase 2, validated Phase 3 |
| A7 | Community data scales without quality degradation | LOW | Gaming vectors analyzed; countermeasures designed | Phase 1, addressed Phase 2 |
| A8 | VeritasChain is not an immediate competitive threat | LOW | Pre-revenue, pre-adoption; monitor | Phase 1 |

## Validated (No Longer Assumptions)

| # | Assumption | Validation | Phase |
|---|---|---|---|
| V1 | PropVerify is NOT an NRSRO/CRA | Legal assessment confirms non-classification | Phase 3 |
| V2 | Web scraping public rules is legally defensible | hiQ v. LinkedIn precedent; Legal Advisor confirmed | Phase 3 |
| V3 | Token rejection was the right decision | Legal Advisor: saved $300-850K in regulatory costs | Phase 3 |
| V4 | Trust score can be architecturally isolated from B2B payment | Schema-level DB isolation with automated testing | Phase 2 |
| V5 | Per-firm phase transition resolves weight discrepancy | Systems Architect + Incentive Designer converged | Phase 2 |
