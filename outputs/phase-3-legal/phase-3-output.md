# Phase 3 Output: Legal & Risk Assessment

**Project**: Therapy & Diagnosis Center for Children with Special Needs — Warsaw, Poland
**Phase**: 3 of 5
**Status**: Complete

---

## 1. Entity Structure

### Decision: Fundacja + Sp. z o.o. Hybrid (Sequential Formation)

**Sp. z o.o.** (formed Month -3 via S24):
- All commercial therapy and diagnostic services
- B2B school contracts
- Employment contracts for therapists
- Founder salary and dividend distribution
- Podmiot leczniczy registration
- BGK microloan recipient

**Fundacja** (formed Month -2 to -1, minimal activity in Year 1):
- Registered early to start PFRON 24-month eligibility clock
- Year 1: minimal documented activities (parent workshops, community outreach, 2-3 pro-bono cases/month)
- Year 2+: grant applications (PFRON, EU/ESF+, Warsaw municipal)
- OPP status target: Year 3+
- Tax-deductible donations
- Social mission brand

**Financial case**: Net benefit ~192,000 PLN over 3 years (240K grants/donations + 13K CIT savings - 45K additional compliance - 16K reduced founder take-home). Breakeven at only 32K PLN in grants over 3 years.

**Formation costs**:
- Sp. z o.o.: 5,600-8,600 PLN (share capital + registration + legal)
- Fundacja: 2,500-5,200 PLN (notarial + KRS + statute drafting)
- Inter-entity agreements: 2,000-4,000 PLN (deferred to when needed)
- Total: ~10,100-17,800 PLN

**Review point**: Month 18 — if no grant funding materialized, evaluate winding down the fundacja.

---

## 2. Licensing & Registration

### Podmiot Leczniczy Registration (RPWDL)

**Required**: YES — the psychiatric diagnostic service unambiguously triggers registration under the Act on Medical Activity.

**Timing**: Initiate before opening (Month -1), not after. Application submitted when facility is substantially complete and OC insurance is purchased. Target: registration confirmed by Month 1-2, before psychiatrist starts (Month 3-4).

**Requirements**:
- Kierownik podmiotu leczniczego (medical director) — working assumption: the psychiatrist
- Facility documentation (floor plan, equipment list, sanitary compliance evidence)
- OC professional liability insurance (3,000-5,000 PLN/year)
- RPWDL electronic application
- Wojewoda review (2-4 weeks) + potential on-site inspection

**Ongoing obligations**: Medical documentation standards, patient rights compliance, quality reporting, RPWDL updates within 14 days of changes

### Therapist Certification Requirements

| Role | Regulation Status | Required Qualification | Notes |
|---|---|---|---|
| SI therapist (founder) | Not state-regulated | PSTIS Level I + II certification + Master's degree | Standard; monitor for future regulation |
| Speech therapist | In regulatory flux (2025 draft law pending) | Master's in logopedia | Monitor draft law; require highest standard |
| Psychologist | Partially regulated (2001 Act never fully implemented) | Master's in psychology | Clinical/developmental specialization recommended |
| Child psychiatrist | Fully regulated | Medical degree + specjalizacja in child psychiatry + PWZ + Izba Lekarska registration | Non-negotiable; verify all credentials before engagement |

### Diagnostic Authority

- **Can the center issue ASD/ADHD diagnoses?** YES — via qualified psychiatrist within a registered podmiot leczniczy
- **Are private diagnoses legally recognized?** YES for clinical/medical purposes. NO for school accommodations directly — only public PPPs issue the orzeczenie o potrzebie ksztalcenia specjalnego
- **Practical workflow**: Center provides clinical diagnosis + comprehensive documentation → parents present to local PPP → PPP issues orzeczenie (using center's documentation)
- **Marketing message must be precise**: "Comprehensive diagnosis within 2 weeks + full documentation for the school certification process" — NOT "we give you the certificate for school"

### Facility Compliance

| Inspection | Required | Timeline | Cost |
|---|---|---|---|
| Sanepid (State Sanitary Inspector) | YES | 2-3 weeks before opening | 4,700-9,400 PLN in compliance items |
| PSP fire safety opinion | YES — hard gate for children's facility | 2-3 weeks before opening | 4,500-10,900 PLN in compliance items |
| Building code (change of use notification) | YES | 30 days processing | 2,000-5,000 PLN documentation |
| Structural engineer (SI room ceiling) | YES | During buildout | 1,000-3,000 PLN |

---

## 3. Data Protection & RODO Compliance

### DPIA (Data Protection Impact Assessment)

**Mandatory** under GDPR Article 35 — three triggering criteria:
1. Special category data (health data)
2. Vulnerable individuals (children with disabilities)
3. Systematic monitoring (ongoing therapy with progress tracking)

**Timeline**: Complete 2-4 weeks before opening, before any data collection
**Cost**: 3,000-6,000 PLN (outsourced); 1,500-3,000 PLN (internal + legal review)
**Must include**: Transfer Impact Assessment for Google and Meta/WhatsApp

### Consent Framework (5 Forms + Custody Verification)

| # | Consent | When | Withdrawable? |
|---|---|---|---|
| 1 | Health data processing | Intake | Yes (terminates therapy; records retained) |
| 2 | Cross-therapist data sharing | Before first multi-therapist session | Yes (becomes single-service client) |
| 3 | WhatsApp opt-in | Intake (optional) | Yes (switch to phone/email) |
| 4 | School data sharing | Per-school, when proposed | Yes (parents share directly) |
| 5 | Marketing | Intake (optional) | Yes (removed from lists) |

**New requirement (Phase 3)**: Parental authority / custody verification at intake. Request proof of parental authority; in joint custody cases, both parents ideally sign.

### WhatsApp — The Definitive Position

| Use Case | Permitted? |
|---|---|
| Appointment reminders | Yes — no conditions |
| Logistics ("bring indoor shoes") | Yes — no conditions |
| Brief session summary ("we worked on balance today, Kacper did well") | Yes — with opt-in consent |
| Detailed clinical observations | **No** — send via email or discuss in person |
| Diagnostic results | **No** — in-person delivery + password-protected PDF |
| Progress reports | **No** — email (password-protected PDF) |
| Medication discussions | **No** — phone or in-person only |
| Photos/videos of children | **No** — never via any messaging platform |

### Critical Gap: Proassist Audit Logging

Before signing the Proassist contract, verify:
- Patient record access logging (who viewed what, when)
- Record modification logging (who changed what, when)
- Login/authentication event logging
- Log retention period

**If Proassist lacks audit logging: this is a deal-breaker.** Evaluate alternatives.

### Google Workspace Limitation

Admin Console retains audit logs for 6 months only. **Mitigation**: Monthly export of audit logs to a restricted archive folder. Include in admin's monthly task checklist.

---

## 4. Employment & Labor Law

### Employment Model

| Role | Contract Type | Rationale |
|---|---|---|
| Speech therapist (Day 1) | UoP (employment) | Full-time at center; clearly employment relationship |
| Psychologist (Month 2-3) | B2B initially → UoP by Month 6 | Part-time start; convert when integrated |
| Psychiatrist (Month 3-4) | B2B | Genuine independent contractor; 2 days/month; multiple clients |
| Admin/Care Coordinator | UoP | Full-time; directed work |
| 4th/5th therapists (Month 8+) | UoP | Same as speech therapist |

### 2026 B2B Reclassification Risk (NEW)

PIP gains administrative reclassification powers in 2026. Retroactive ZUS liabilities up to 5 years. Fines up to 90,000 PLN per violation. The decision to use UoP for core therapists is validated and reinforced by this reform.

### Non-Compete Approach

- During employment: Standard non-compete clause (costless)
- Post-employment: **Not recommended** (requires 25% salary compensation per month)
- Instead: **Non-solicitation clause** (12 months, no compensation required) + **confidentiality agreement** (indefinite for client data)

---

## 5. Tax & Financial Structure

### VAT

- **Core therapy/diagnostic services**: VAT-exempt under Art. 43(1)(18)-(19)
- **B2B school training**: Likely 23% VAT (unless accredited educational institution)
- **Input VAT recovery**: Minimal (~1-2% of purchases recoverable)
- **Non-recoverable VAT on rent**: ~22,000 PLN/year (factored into costs)

### CIT

- **Sp. z o.o.**: 9% (small taxpayer rate; revenue far below 2M EUR threshold)
- **Fundacja**: 0% if surplus spent on statutory purposes (health, disability, education)
- **Year 1 loss carry-forward**: 50% offset in Year 2, remaining in Year 3

### Founder Compensation (Recommended)

- Year 1: Board member remuneration via uchwala (avoids ZUS): 3,000-5,000 PLN/month + dividends from Year 2
- Year 2: 7,000-9,000 PLN/month + dividends
- ZUS optimization: Voluntary health insurance (not full voluntary ZUS) until revenue stabilizes

### Funding — Revised

| Source | Amount | Timeline | Status |
|---|---|---|---|
| Personal savings | 150,000 PLN | Pre-launch | Confirmed |
| BGK microloan (via sp. z o.o.) | 60,000 PLN | Pre-launch (2-4 months) | To apply |
| Grants (via fundacja) | 0 PLN Year 1 (base case) | Year 2-3 | Aspirational |
| Warsaw municipal grants | 10-20K PLN possible Year 1 | If fundacja registered early | Upside only |
| Total cash needed (to breakeven) | **300,000-350,000 PLN** | Revised from 280-320K | Compliance costs added |

---

## 6. Risk Classification Summary

### Showstoppers (5) — Must Resolve Before Launch

| # | Risk | Resolution | Cost | Timeline |
|---|---|---|---|---|
| S1 | Operating without podmiot leczniczy registration | Register before psychiatrist starts | 2-5K PLN | 4-8 weeks |
| S2 | Processing children's health data without DPIA | Complete DPIA before any data collection | 3-6K PLN | 2-4 weeks |
| S3 | No parental consent forms | Draft and implement all 5 forms | 1-3K PLN | 1-2 weeks |
| S4 | Unverified psychiatrist credentials | Verify PWZ + specjalizacja + Izba Lekarska | 0 PLN | 1 day |
| S5 | No OC professional liability insurance | Purchase before opening | 3-5K PLN/year | 1-2 weeks |

### Material Risks (6)

- M1: Therapist B2B misclassification (20-40K PLN/year retroactive per therapist)
- M2: Transfer pricing violations between fundacja and sp. z o.o.
- M3: Data breach (WhatsApp wrong-recipient or lost device)
- M4: Non-compliant medical documentation
- M5: Foundation income used for non-statutory purposes
- M6: Inadequate cross-therapist data sharing consent

### New Compliance Requirements (Phase 3 Additions)

- Parental authority / custody verification in intake procedure
- Mandatory child abuse reporting protocol (healthcare professionals are mandated reporters)
- CCTV information notice (posted at entrance)
- Patient rights display in waiting area
- Data Subject Request handling procedure
- Formal data retention schedule covering all data categories

---

## 7. Compliance Roadmap (Revised)

### Month -4 to -3: Pre-Formation
- Engage healthcare lawyer (radca prawny): 2-5K PLN retainer
- Engage accountant experienced with hybrid structures: 800-1,500 PLN/month
- Verify lease permits medical/therapy use for children
- Check building use classification and fire safety certificate

### Month -3 to -1: Entity Formation
- Register sp. z o.o. via S24 (Week 1-2)
- Form fundacja (Week 2-8: statute drafting, notarial act, KRS filing)
- Sign lease (after use verification)
- Begin facility buildout
- Begin DPIA work (during buildout)
- Pre-contract Proassist audit logging verification

### Month -1 to 0: Pre-Opening
- Complete DPIA + all consent forms
- Purchase OC insurance
- Submit podmiot leczniczy RPWDL application
- Sanepid pre-inspection consultation
- Formal Sanepid + PSP fire safety inspections
- Execute DPAs with Proassist and Google
- Staff hiring, contracts, RODO training
- Prepare custody verification and mandatory reporting protocols

### Month 0: Opening (Therapy Services)
- SI therapy + speech therapy begin
- RPWDL application in process
- Full RODO compliance active

### Month 1-3: Stabilization
- RPWDL registration confirmed
- Psychologist joins (B2B initially)
- First quarterly access review
- First incident response tabletop exercise

### Month 3-4: Diagnostic Launch
- Psychiatrist engaged (B2B contract, kierownik role)
- Diagnostic services begin (RPWDL must be confirmed)
- Update DPIA for expanded services

### Month 4-6: Growth
- Admin → care coordinator role evolution
- Psychologist B2B → UoP conversion
- Begin Warsaw municipal grant applications (via fundacja)

### Year 1+: Ongoing
- Annual RODO compliance review (2-4K PLN)
- Annual OC insurance renewal (3-5K PLN)
- Annual KRS filings for both entities
- Monthly Google Workspace audit log exports
- Quarterly access reviews
- PFRON eligibility reached at Month 24 (fundacja)

---

## 8. Revised Assumption Register (Post-Phase 3)

| # | Assumption | Risk | Status |
|---|---|---|---|
| A1 | Parents will shift therapy spend to coordinated center | HIGH | Untested — pre-launch interviews needed |
| A2 | Coordination produces better retention + satisfaction | MEDIUM | Reframed as retention metric |
| A3 | Schools will pay for training partnerships | HIGH | Untested — include cost-of-sale threshold |
| A4 | Can recruit 3-5 qualified specialists | MEDIUM | Untested — begin Month -3 |
| A5 | Physical center is correct starting model | LOW | **Validated (Phase 1+2)** |
| A6 | NFZ contracts viable within 18 months | MEDIUM | Untested — not pursuing for 18 months |
| A7 | Word-of-mouth sufficient for early acquisition | MEDIUM | Founding Families + Polecam programs designed |
| A8a | Warsaw market large enough (aggregate) | LOW | **Validated** |
| A8b | Sufficient demand in selected neighborhood | MEDIUM | Requires location-specific validation |
| A9 | Regulatory requirements navigable in 6 months | MEDIUM | **Conditionally validated (Phase 3)** — therapy services in 4-5 months; diagnostics in 6-7 months with parallel execution |
| A10 | B2B school channel creates referral flywheel | HIGH | Reframed as Year 2-3 strategic investment |
| A11 | Majority of clients enter as multi-modality | HIGH | Determines coordination positioning |
| A12 | Therapists will sustain coordination documentation | HIGH | Coordination is the differentiator AND the risk |
| A13 | Hybrid entity structure worth the complexity | MEDIUM | **Validated (Phase 3)** — net benefit ~192K PLN over 3 years if grants materialize; 32K PLN breakeven bar |
| A14 | Part-time psychiatrist (2 days/month) sufficient for diagnostic demand | MEDIUM | **New** — at 5-10 diagnostics/month by Month 6, 2 days may be insufficient. Monitor and increase. |
| A15 | Proassist meets all regulatory requirements (audit logging, RODO) | MEDIUM | **New** — must verify before contract. Deal-breaker if not. |

---

## 9. Marketing Compliance (Preview for Phase 4)

### Key Rules
- **No advertising of medical services** — only factual information about services, team, pricing
- **No health outcome claims** — "the best therapy" or "guaranteed results" prohibited
- **No solicited testimonials for advertising** — parents can leave unsolicited Google reviews
- **No before/after claims** — no specific outcome claims for individual children
- **No photos of client children** in marketing materials (use stock/illustrations)
- **Educational content is the safest marketing** — blog posts, workshops, social media education
- **Google Ads permitted** with factual copy: "Therapy center for children — SI, speech therapy, diagnostics"
- **School presentations are legally clean** — educational content with services mentioned at end
- **Pricing transparency is expected** — publicly listing session prices is permissible

---

*Phase 3 consolidated by the Orchestrator. All deliverables cross-validated through structured challenge round. See `debate-log.md` for full challenge and resolution record.*
