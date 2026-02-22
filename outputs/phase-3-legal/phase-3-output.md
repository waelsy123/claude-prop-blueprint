# Phase 3: Legal & Risk Assessment — PropVerify

> **Disclaimer**: This analysis is for informational and planning purposes only.
> It does not constitute legal advice. Engage qualified legal counsel for
> binding opinions before making compliance decisions.

---

## 1. Regulatory Landscape

### What PropVerify Is (and Is Not)

PropVerify is a **consumer review and data aggregation platform** for the prop trading industry. It is NOT:
- A broker or dealer
- A financial advisor
- A money transmitter
- A trading platform
- A securities issuer

This classification is critical because it determines which regulations apply. PropVerify is most analogous to Glassdoor (employer reviews), G2 (software reviews), or Yelp (business reviews) — applied to the financial services niche.

### Applicable Regulatory Frameworks

| Jurisdiction | Regulation | Trigger | Requirements | Compliance Cost | Timeline |
|---|---|---|---|---|---|
| **US (Federal)** | Section 230 (CDA) | Platform hosts user-generated content | Provides immunity for user-generated content if PropVerify does not author/edit reviews. Must not materially alter meaning of user submissions. | $0 (structural) | Immediate |
| **US (Federal)** | FTC Act (Section 5) | Consumer-facing platform with reviews and affiliate links | Endorsement disclosures, truthful advertising, clear labeling of paid/affiliate content. Must comply with FTC Endorsement Guides. | $2K-$5K (legal review of disclosure practices) | Before launch |
| **US (Federal)** | CAN-SPAM | Sending emails (notifications, marketing) | Opt-out mechanism, accurate sender info, no deceptive subject lines | $0 (standard practice) | Before launch |
| **US (State - CA)** | CCPA/CPRA | Collecting data from California residents | Privacy policy, opt-out of sale, data access/deletion rights, annual privacy notice | $3K-$10K (privacy policy + tooling) | Before launch |
| **US (State - Various)** | State consumer protection laws | Operating a review platform | Truthful business practices, no deceptive practices. NY, IL, TX have specific disclosure requirements. | Included in general legal review | Before launch |
| **EU** | GDPR | Processing data of EU residents | Lawful basis for processing, data subject rights (access, deletion, portability), DPA, privacy impact assessment, potential DPO appointment | $5K-$15K (setup) + $2K-$5K/yr | Before serving EU users |
| **EU** | Digital Services Act (DSA) | Platform hosting user-generated content | Transparency reporting, notice-and-action for illegal content, trusted flaggers, complaint handling | $5K-$10K (process design) | Within 6 months of EU launch |
| **EU** | P2B Regulation | If PropVerify ranks/rates businesses | Transparency in ranking methodology, no unfair self-preferencing, complaint handling for ranked businesses | $0-$2K (methodology publication is already planned) | Before EU launch |
| **UK** | UK GDPR + DPA 2018 | Processing data of UK residents | Similar to EU GDPR, with ICO as supervisory authority | Included in GDPR compliance | Before serving UK users |
| **UK** | Defamation Act 2013 | Publishing ratings/reviews about businesses | Defense of truth, honest opinion, public interest. More plaintiff-friendly than US. Section 5 defense for operator of website (user-generated content). | $5K-$15K (legal opinion) | Before serving UK market |
| **UK** | Consumer Protection from Unfair Trading Regulations 2008 | Affiliate/referral income | Disclosure of commercial relationships | Included in FTC compliance | Before UK launch |

### Key Regulatory Finding: PropVerify Does Not Require Financial Services Licensing

PropVerify does NOT:
- Execute trades → no broker-dealer registration
- Provide personalized investment advice → no investment adviser registration (publishing general ratings/comparisons is editorial, not advice)
- Hold or transmit money → no money transmitter/MSB registration
- Issue tokens or securities → no securities registration

**However**, this classification depends on PropVerify NOT crossing certain lines:
- Do not recommend specific prop firms as "suitable" for specific users (that's personalized advice)
- Do not execute any financial transactions on behalf of users
- Do not guarantee trading outcomes or prop firm reliability
- Clearly label all content as informational, not advisory

---

## 2. Risk Classification

### Showstoppers

| Risk | Description | Resolution Required | Estimated Cost |
|---|---|---|---|
| None identified | PropVerify's business model does not trigger financial services licensing requirements, and its core function (aggregating user reviews) is protected speech in major jurisdictions. | N/A | N/A |

**Assessment**: No showstopper legal risks were identified. This is a significant advantage of the "sell shovels" model — PropVerify avoids the regulatory complexity that prop firms themselves face.

### Material Risks

| # | Risk | Probability | Impact | Mitigation | Cost |
|---|---|---|---|---|---|
| M1 | **Defamation lawsuit from a poorly-rated firm** (especially in UK) | High (60%+) | Medium-High | Section 230 (US), Section 5 defense (UK DSA), transparent methodology, user-generated content, don't editorialize. Pre-arrange legal counsel. Carry media liability insurance. | $10K-$30K/yr (insurance + retained counsel) |
| M2 | **GDPR compliance failure** (data breach, inadequate privacy controls) | Medium (30%) | High | Privacy-by-design architecture, data minimization, DPA appointment, breach notification procedures. PII auto-redaction in evidence submissions. | $10K-$20K (initial) + $5K/yr |
| M3 | **FTC enforcement over affiliate disclosure failures** | Medium (25%) | Medium | Clear, conspicuous disclosure on all pages with affiliate links. Follow FTC Endorsement Guides explicitly. Regular compliance audits. | $2K-$5K (initial review) |
| M4 | **Prop firm registers PropVerify domain variations or trademarks defensively** | Medium (30%) | Low-Medium | Register key domain variations and file trademark application early. | $3K-$5K (trademark + domains) |
| M5 | **User submits copyrighted material as evidence (platform screenshots)** | Medium (40%) | Low | Fair use defense (transformative use for review/criticism). Terms of service require users to have rights to submitted content. DMCA takedown process. | $1K-$3K (DMCA process) |

### Manageable Risks

| Risk | Mitigation | Monitoring |
|---|---|---|
| Terms of service challenges from rated firms | Clear, well-drafted ToS with dispute resolution. Firms can claim profiles and respond to reviews. | Track firm complaints, maintain response SLA |
| User privacy complaints (traders don't want firms to know they reviewed them) | Anonymous review option. PII auto-redaction. Clear privacy settings. | Privacy complaint volume, data access requests |
| Jurisdictional complexity as user base grows globally | Start with US/EU/UK. Add jurisdictions methodically. Use geo-blocking for regulated features if needed. | Monitor registration geography, legal developments |
| Competitor IP claims | Don't scrape competitor sites. Use publicly available data. Original scoring methodology is PropVerify's IP. | Monitor for cease-and-desist communications |

### Monitored Risks (Regulatory Horizon)

| Development | Jurisdiction | Timeline | Impact | Preparation |
|---|---|---|---|---|
| EU AI Act implementation | EU | 2025-2027 | If scoring algorithm is classified as "AI system" affecting access to financial services, may trigger transparency and audit requirements | Monitor classification guidance; scoring is statistical, not AI, but boundary is fuzzy |
| FTC review of online reviews | US | Ongoing | Potential new rules on fake review detection, disclosure requirements | Already aligned — PropVerify's verification system exceeds likely requirements |
| UK Online Safety Act implementation | UK | 2025-2026 | Content moderation requirements, user verification | Monitor implementation guidance; PropVerify's moderation system should comply |
| Prop firm industry-specific regulation | US/EU/UK/Canada | 2025-2028 | If regulators classify prop firms as investment schemes, demand for PropVerify increases (firms need compliance signals). If prop firms are banned, PropVerify's market disappears. | Structure business to be valuable under multiple regulatory scenarios. Data and methodology could pivot to other financial review verticals. |

---

## 3. Token/Incentive Regulatory Analysis

### Assessment: PropVerify's Incentive System Does NOT Trigger Securities Regulation

The reputation points system proposed in Phase 2 is:
- **Non-transferable**: Cannot be sold, traded, or converted to money
- **Non-monetary**: Represent platform trust/reputation, not financial value
- **Utility only**: Unlock platform features (verification powers, premium access)
- **Not investment contracts**: No expectation of profit, no common enterprise, no reliance on others' efforts for financial return (fails all prongs of Howey Test)

**Recommendation**: Keep it this way. Do NOT introduce transferable tokens, buyback mechanisms, or financial rewards for reputation points. The moment points can be converted to money, the analysis changes significantly.

### Affiliate Revenue Neutrality

**Risk**: If PropVerify earns affiliate/referral fees from firms it rates, this creates a perceived (and potentially actual) conflict of interest that could undermine both trust and legal defenses.

**Mitigation structure**:
1. All affiliate relationships disclosed on firm profile pages ("PropVerify earns a referral fee if you sign up through this link")
2. Affiliate revenue does NOT influence scoring (enforced through architectural separation — scoring engine cannot access revenue data)
3. Publish aggregate affiliate revenue data annually (transparency builds trust)
4. Alternative: PropVerify earns affiliate only from PropVerify Premium subscriptions, not from firm referrals. This is the cleaner model and recommended approach.

**Legal Advisor recommendation**: The cleanest approach is **no affiliate revenue from rated firms**. Monetize through trader subscriptions and firm badge fees instead. If firm affiliate revenue is pursued, the disclosure and separation requirements are significant and ongoing.

---

## 4. Recommended Corporate Structure

### Option Analysis

| Structure | Jurisdiction | Advantages | Disadvantages | Recommendation |
|---|---|---|---|---|
| **US LLC (Delaware)** | Delaware, US | Simple, flexible, low cost, well-understood, strong legal precedents for platform liability protection | No EU presence, may need separate entity for EU data processing | **Recommended for launch** |
| **US C-Corp (Delaware)** | Delaware, US | Better for raising VC investment, established legal framework | More expensive, double taxation, overkill for early stage | Consider when raising institutional capital |
| **UK Ltd** | UK | UK/EU proximity, English-speaking legal system, tech-friendly | More restrictive defamation law, Brexit complications for EU data | Not recommended as primary entity |
| **Irish Ltd** | Ireland | EU base, English-speaking, tech company precedent, favorable tax | Setup complexity, need local director | Consider for EU data processing entity if needed |
| **Dual structure: US LLC + EU subsidiary** | US + EU | Best of both worlds — US for operations and legal protection, EU entity for GDPR compliance and EU user trust | Higher cost, dual compliance burden | When EU users >30% of base |

### Recommended Approach

**Phase 1 (Launch)**: Delaware LLC. Simple, protective, cheap. Serve global users from US entity with GDPR-compliant data practices.

**Phase 2 (EU growth)**: Establish EU entity (Ireland or Netherlands) for EU data processing. Appoint EU Data Protection Representative under GDPR Art. 27 (required for non-EU companies processing EU data).

**Phase 3 (Scale)**: Convert to C-Corp if raising institutional capital. Maintain subsidiary structure.

---

## 5. Compliance Roadmap

| Phase | Requirements | Actions | Priority |
|---|---|---|---|
| **Pre-Launch** | Entity formation, terms of service, privacy policy, FTC disclosure compliance | Form Delaware LLC. Draft ToS (with user-generated content protections, dispute resolution, limitation of liability). Draft privacy policy (GDPR + CCPA compliant). Implement affiliate disclosure. | Critical |
| **Launch** | Operational compliance | DMCA takedown process. Cookie consent (GDPR). Data processing records. User data access/deletion workflow. | Critical |
| **Month 3-6** | Defamation protection | Engage retained counsel familiar with platform liability. Obtain media liability insurance. Document methodology publication and editorial independence policy. | High |
| **Month 6-12** | Trademark and IP | File trademark application for "PropVerify" and "PropVerify Verified." Register key domain variations. | Medium |
| **Year 2** | EU expansion | Establish EU subsidiary or appoint Art. 27 representative. Conduct DPIA (Data Protection Impact Assessment). Review DSA obligations. | Medium |
| **Ongoing** | Monitoring | Quarterly legal review of regulatory developments. Annual privacy audit. Incident response plan. | Medium |

---

## 6. Required Disclosures & Terms

### Required on Every Page with Firm Data
- "Scores are calculated from community-submitted data using [published methodology link]. PropVerify does not guarantee the accuracy of user-submitted information."
- Affiliate disclosure (if applicable): "PropVerify may earn a fee if you sign up through links on this site. Affiliate relationships do not influence firm scores."

### Required in Terms of Service
- User-generated content license (users grant PropVerify right to display, aggregate, and analyze submissions)
- Limitation of liability (PropVerify provides information, not financial advice)
- Dispute resolution mechanism for rated firms (right to claim profile, respond to reviews, request correction of factual errors)
- Acceptable use policy (prohibit fake reviews, astroturfing, harassment)
- Account termination for fraud

### Required in Privacy Policy
- What data is collected and why (lawful basis under GDPR)
- How evidence/screenshots are processed (PII redaction, storage duration)
- Third-party data sharing (analytics providers, hosting, OCR services)
- User rights (access, deletion, portability, objection)
- Data retention periods
- Cookie policy and consent mechanism

---

## 7. Product Impact Summary

### Features Affected by Compliance

| Feature | Compliance Requirement | Impact |
|---|---|---|
| **Firm scoring** | Must publish methodology, provide dispute mechanism for firms | Positive — transparency was already planned |
| **User reviews** | Must have content moderation, DMCA process, notice-and-action | Moderate implementation effort — standard for UGC platforms |
| **Evidence submission** | Must auto-redact PII, implement retention policies, provide deletion | Requires engineering work for PII detection in images |
| **Affiliate links** | Must disclose clearly, must not influence scores | Architectural separation required; or eliminate firm affiliate revenue entirely |
| **Email notifications** | CAN-SPAM compliance, GDPR consent for marketing | Standard — opt-in for marketing, transactional emails permitted |
| **Anonymous reviews** | Must still collect enough info for fraud prevention, but protect anonymity from reviewed firms | Design tension — resolve through pseudonymous system (PropVerify knows identity, firm does not) |

### Impact on Timeline

No compliance requirement creates a launch-blocking delay if the recommended approach is followed:
- ToS, privacy policy, disclosures: 2-3 weeks with legal template + counsel review
- PII auto-redaction: engineering effort within normal development timeline
- DMCA/dispute process: can launch with manual process, automate later

**The "sell shovels" model is inherently less regulated than running a prop firm.** This is a structural advantage.
