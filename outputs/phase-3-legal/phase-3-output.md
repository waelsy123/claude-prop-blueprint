# Phase 3 Output: Legal & Risk Assessment — Consolidated

**Status**: Final (all agents converged)
**Deliverables**:
- `deliverables/legal-assessment.md` (Legal Advisor, v1.0)
- `deliverables/domain-validation-legal.md` (Domain Expert)
- `deliverables/security-compliance-alignment.md` (Security Specialist)
- `debate-log.md` (challenge/revision record)

---

## 1. Legal Classification

**PropVerify is a consumer information and review platform** — analogous to Consumer Reports, Glassdoor, or Trustpilot. This classification is the foundation of the legal strategy:

- **NOT** a Nationally Recognized Statistical Rating Organization (NRSRO)
- **NOT** an EU Credit Rating Agency (CRA)
- **NOT** an investment adviser, broker-dealer, or money services business
- **NOT** a financial services provider of any kind

This classification activates:
- **Section 230** (US) for user-submitted content
- **First Amendment** (US) for published scores and analysis
- **SPEECH Act** (US, 2010) prevents enforcement of foreign defamation judgments inconsistent with First Amendment

**Monitored risk**: If PropVerify reaches 200K+ users and scores become de facto industry standards, regulators may revisit the CRA classification. Proactive regulatory engagement recommended at that threshold.

## 2. Risk Register (Final)

### Showstopper Risks

| # | Risk | Resolution | Pre-Launch Cost |
|---|---|---|---|
| S1 | UK/UAE defamation exposure | Factual-only content; US incorporation; legal defense reserve ($50-100K); delay UAE firm coverage | $10K-25K |
| S2 | GDPR non-compliance for bank statements | Extract-and-delete pipeline; DPIA before Day Two; 30-day deletion; DPO assessment | $15K-30K |

### Material Risks

| # | Risk | Mitigation | Cost |
|---|---|---|---|
| M1 | Trust score liability (high-scored firm collapses) | Disclaimers; published methodology; E&O insurance; no "endorsement" language | $8K-18K |
| M2 | FTC challenge to "neutral/independent" claims | Replace with "data-driven" / "algorithmically separated"; proactive B2B disclosure | $5K-10K |
| M3 | Web scraping C&D from hostile firms | Only scrape public data; respect robots.txt; legal response templates; manual fallback | $3K-8K |
| M4 | B2B model triggers "investment adviser" argument | No personalized recommendations; present data not advice; legal opinion letter | $5K-10K |
| M5 | Cross-border data transfer restrictions | SCCs for EU; monitor India DPDP localization; EU subsidiary at scale | $5K-15K |
| M6 | Prop firm industry regulation uncertainty | Monitor FCA/CFTC/ESMA; build platform flexibility for adjacent markets | $5K-10K/yr |
| M7 | Breach of trader PII | Data minimization; encryption; breach response plan; cyber liability insurance | $8K-25K |
| M8 | **Tortious interference — trader NDA clauses** (NEW) | ToS disclaimer; anonymous submission; never require contractually prohibited data | $3K-8K |
| M9 | **Rule data accuracy liability** (NEW) | Disclaimers on all rule data; human review; correction mechanism | $2K-5K |

### Manageable Risks (7 items)

Cookie consent, CAN-SPAM, EU cooling-off, Verified Contributor badge language, IP/DMCA, employment classification for content ops, tax obligations across jurisdictions.

### Monitored Risks (6 items)

Financial rating agency reclassification, AI regulation for LLM extraction, prop firm industry ban, data localization trends, anti-scraping legislation, platform liability expansion.

## 3. Corporate Structure

**Phase 1 (Launch through Year 1)**: Delaware C-Corp
- Strongest Section 230 + First Amendment protection
- Standard structure for venture funding
- Most developed case law for review platforms

**Phase 2 (Year 2+ or significant EU user base)**: Add EU subsidiary (Ireland)
- Eliminates cross-border data transfer issues
- EU-local contracting entity for B2B

**Insurance requirements** (pre-launch):
- E&O (Errors & Omissions): $3K-8K/year
- Cyber liability: $2K-5K/year
- D&O: $3K-8K/year
- Legal defense reserve: $50K-100K

## 4. Compliance Roadmap Summary

| Phase | Timeline | One-Time Cost | Ongoing Cost |
|---|---|---|---|
| Pre-Launch | Months -3 to 0 | $35K-82K | $7K-20K/yr |
| Day One | Months 0-6 | $13.5K-29K | Minimal |
| Day Two | Months 6-12 | $25K-53K | $5K-15K/yr + potential DPO |
| Scale | Months 12-24+ | $60K-150K | $40K-100K/yr |
| **Total through Year 2** | | **$133K-314K** | **$52K-135K/yr** |

**Critical insight**: ~70% of pre-launch legal spend is non-negotiable and must be budgeted into initial funding.

## 5. Product Impact

### Features Modified for Compliance

1. Trust score display: inline disclaimer + confidence intervals + methodology link
2. Bank statement upload: extract-and-delete pipeline (30-day deletion)
3. Identity verification: verify-and-delete via third-party provider
4. Marketing language: "neutral" → "data-driven"; "independent" → "architecturally separated"
5. B2B disclosure page: permanent footer link on all pages
6. EU subscription flow: 14-day cooling-off period
7. Firm profile content: factual only, no editorial characterizations
8. UAE firm coverage: delayed until legal opinion obtained

### No Features Removed

All Phase 1/2 product decisions survive legal review. No showstoppers require fundamental redesign.

### Go-to-Market Timeline Impact

0-4 weeks if legal work runs parallel to engineering. DPIA must start at Month 3 to avoid blocking Day Two launch.

## 6. Key Legal Defenses

### Defamation Defense

| Jurisdiction | Risk | Defense | Certainty |
|---|---|---|---|
| US | LOW | First Amendment + actual malice standard + Section 230 + anti-SLAPP | High |
| UK | MEDIUM | Truth + honest opinion + public interest defense (Defamation Act 2013) | Medium |
| UAE | HIGH | Limited — truth not always a defense; criminal penalties possible | Low |

**Content framework**: No editorial characterizations. No "scam" or "trustworthy" language. Only data, algorithmic scores labeled as opinions, published methodology, and right of reply for firms.

### DMCA Defense

DMCA takedowns expected as the **primary** legal harassment vector. Counter-notification process pre-drafted. DMCA abuse tracked and published in transparency report.

### Web Scraping Defense

Legally defensible under hiQ v. LinkedIn (2022) and Van Buren v. United States (2021). Only scrape public data. Respect robots.txt. Transform data (normalization), don't copy verbatim.

## 7. Decisions Made in Phase 3

1. **Delaware C-Corp** at launch with EU subsidiary at scale
2. **"Data-driven"** replaces "neutral" in all marketing
3. **30-day deletion** for bank statements (not 90 days)
4. **Verify-and-delete** for identity documents via third-party provider
5. **UAE firm coverage delayed** until legal opinion obtained
6. **Legal defense reserve** of $50K-100K from initial funding
7. **Tortious interference risk** acknowledged with mitigation strategy for trader NDA clauses
8. **Automated breach detection** pipeline added to compliance roadmap (P1)
9. **Token rejection validated** — saved $300K-850K in regulatory costs

## 8. Open Questions for Phase 4

1. **Growth Lead**: How does the $35K-82K pre-launch legal spend affect runway? Must be included in funding requirements.
2. **Growth Lead**: UAE firm coverage delay — how does this affect competitive positioning? UAE is a major prop firm hub.
3. **Growth Lead**: Marketing language change ("data-driven" not "neutral") — how does this affect positioning and messaging?
4. **Growth Lead**: Cold start budget ($18-30K) + legal budget ($35-82K) = $53K-112K before generating revenue. Total pre-revenue burn?

---

*Phase 3 complete. All agents converged. Forwarding to Phase 4: Growth & Adoption Strategy.*
