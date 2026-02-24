# Phase 2 Output: Design & Operations Planning

**Project**: Therapy & Diagnosis Center for Children with Special Needs — Warsaw, Poland
**Phase**: 2 of 5
**Status**: Complete

---

## 1. Operations Summary

### Facility
- **Size**: 120 m2, 3 rooms (1 SI @ 30 m2, 2 general @ 15 m2 each), reception, admin, storage, restrooms
- **Location**: Bielany or Ursynow district (family demographics, transit access, reasonable rent)
- **Design**: Sensory-friendly throughout — warm LED lighting, sound-absorbing materials, no fluorescents, no scented products, neutral colors, multiple textures in waiting area
- **Key compliance**: Sanepid inspection, fire safety certificate, wheelchair access, child-accessible restroom

### Daily Operations
- Sessions run 50 min + 10 min changeover, 8:00-18:00 (10 slots/room/day)
- **Therapist cap: 5 sessions/day** (reduced from 6 after Phase 2 debate — 6th slot is protected coordination time)
- Block scheduling for multi-service families (e.g., SI at 15:00, speech at 16:00)
- Founder has 2 protected non-clinical hours/day (management, recruitment, B2B)

### Coordination SOPs (The Differentiator)
The coordination value proposition is operationalized through 5 specific mechanisms:

1. **Treatment plans**: Shared Google Doc per child, structured by modality, updated weekly by each therapist (5 min)
2. **Case conferences**: Tiered frequency — new clients weekly (10 min), stable every 6 weeks (10-15 min), flagged weekly (15 min), all clients quarterly deep review (30 min). Protected time blocks Tue/Thu 8:00-9:00.
3. **Weekly team meeting**: Monday 12:30-13:00, flagged cases only
4. **Session notes**: Same-day completion in Proassist (100% target). Cross-therapist readable.
5. **Care coordinator**: Admin role evolves to dedicated coordinator by Month 4-6 (30+ families). 1:30 family ratio. Manages parent communication, scheduling, progress reports, case conference logistics.

### Staffing Sequence

| Timeline | Team | Monthly Payroll |
|---|---|---|
| Day 1 | Founder (SI) + speech therapist + part-time admin | ~13,500 PLN |
| Month 2-3 | + psychologist | ~20,500 PLN |
| Month 4 | + part-time psychiatrist (B2B, 2 days/month) | ~23,500 PLN |
| Month 4-6 | Admin → care coordinator (role upgrade) | ~25,000 PLN |
| Month 8 | + 4th therapist (SI or speech) | ~32,500 PLN |
| Month 14 | + 5th therapist | ~40,000 PLN |

### Therapist Retention Program
- Competitive salaries (7,000-7,500 PLN gross + employer ZUS)
- Revenue sharing: 5-10% of center revenue above 50K PLN/month, distributed proportionally
- Professional development: 1,500-3,000 PLN/year per therapist
- Caseload management: no therapist carries >30% of total clients
- Career pathways: senior therapist, clinical lead, training specialist roles

---

## 2. Financial Summary

### Revenue Projections (Base Case — Conservative Ramp)

| Period | Revenue | Costs | Net | Cumulative |
|---|---|---|---|---|
| Startup (Month 0) | 0 | 198,500 | -198,500 | -198,500 |
| Year 1 | ~620-660K PLN | ~730K PLN | -70 to -110K | -70 to -110K deficit |
| Year 2 | ~1.1-1.2M PLN | ~780K PLN | 320-420K operating | 250-350K cumulative |

### Key Financial Metrics

| Metric | Value |
|---|---|
| Startup investment | 198,500 PLN |
| Total cash needed (to breakeven) | 280,000-320,000 PLN |
| Cash-flow breakeven | Month 6-7 (conservative) |
| Investment recovery | Month 14-16 |
| Year 2 operating margin | ~35% (pre-tax, pre-bonus) |
| Year 2 net margin (fully loaded) | 18-22% (after ZUS, CIT, bonuses, development) |
| Revenue ceiling (5 therapists, 80%) | ~102K PLN/month |

### Entity Structure: Hybrid (Fundacja + Sp. z o.o.)

**Fundacja** handles: grants (EU, PFRON, municipal), donations (tax-deductible), OPP status (1.5% PIT), subsidized programs for hardship families, social mission brand.

**Sp. z o.o.** handles: commercial therapy, diagnostics, B2B contracts, founder salary, profit distribution, dividends.

**Tax savings vs. LLC-only**: ~20K PLN/year. Grant access via foundation: potentially 50-300K+ PLN over 3 years. Added complexity cost: ~5-8K PLN/year.

### Funding Roadmap

| Source | Amount | Timeline |
|---|---|---|
| Personal savings | 150,000 PLN | Pre-launch |
| BGK microloan | 60,000 PLN | Pre-launch (2-4 month process) |
| PFRON / EU grant (via fundacja) | 30-80,000 PLN | Year 1 (6-12 month cycle) |
| Operating revenue | Covers costs from Month 6-7 | Ongoing |

---

## 3. Technology Summary

### Core Stack

| Component | Product | Cost |
|---|---|---|
| Practice management | Proassist (proassist.pl) | 200-300 PLN/month |
| Collaboration | Google Workspace Business | 80-135 PLN/month |
| Parent communication | WhatsApp Business (logistics only) + Proassist SMS | 0-100 PLN/month |
| Website | Proassist basic → WordPress (Month 3-6) | 0-100 PLN/month |
| **Total** | | **380-635 PLN/month + 3,300-5,200 PLN setup** |

### Data Architecture
- Patient records: Proassist (RODO-compliant, cloud, encrypted)
- Treatment plans and case notes: Google Workspace Shared Drive (structured folders per child)
- Coordination backbone: Proassist (session-level) + Google Workspace (plan-level)
- Financial: Proassist invoicing + external accountant

### Key Decision: WhatsApp Restriction
WhatsApp Business is approved for scheduling and logistics only. Clinical content (session debriefs, observations, progress) must go through RODO-compliant channels (Proassist or email). Parents may opt-in via explicit consent for clinical WhatsApp, but the default is restricted. Legal Advisor to confirm in Phase 3.

---

## 4. Security & Data Protection Summary

### Pre-Opening Requirements (Non-Negotiable)
1. **DPIA completion**: Mandatory under GDPR Article 35 (children's health data + systematic monitoring). Budget 2-4K PLN if outsourced.
2. **5 consent forms drafted**: (a) health data processing, (b) cross-therapist sharing, (c) WhatsApp opt-in, (d) school data sharing, (e) marketing
3. **Data Processing Agreements**: Executed with Proassist and Google before any patient data enters systems
4. **Device encryption**: Full-disk encryption on all laptops (BitLocker/FileVault)
5. **2FA enabled**: On Proassist, Google Workspace, and all accounts
6. **Access control matrix**: Documented who can see what
7. **Staff training**: 2-hour RODO training for all staff before opening

### Top 5 Threats (by likelihood, not sophistication)
1. WhatsApp message sent to wrong parent (clinical content → wrong family)
2. Lost/stolen laptop with patient data
3. Ex-employee retaining system access after departure
4. Therapist discussing client in public/informal setting
5. Unauthorized verbal disclosure between parents in waiting area

---

## 5. Incentive Design Summary

### Parent Referral: "Polecam" Program
- Referring family: 1 free session after referred family's first paid session
- New family: 10% off first month
- CAC per referral: 300-500 PLN (~2% of client lifetime value)
- No urgency tactics, no multi-level chains, no public tracking

### Founding Families Program (First 20 Families)
- 15% discount for first 3 months
- Priority scheduling for 6 months
- 2 quarterly founder dinners (community building)
- Asked (not required) to provide Google review and feedback

### Therapist Retention Incentives
- Revenue sharing: 5-10% of revenue above 50K PLN/month
- Professional development: 1,500-3,000 PLN/year
- Career path: senior therapist, clinical lead, training specialist

---

## 6. Monitoring Framework Summary

### One Metric That Matters: Monthly Billable Sessions (MBS)
Month 1-3: 150+ | Month 4-6: 250+ | Month 7-12: 350+ | Month 13+: 450+

### 5 Early Warning Signals
1. **Inquiry rate drop** (>25% below target for 2 consecutive weeks) — demand problem
2. **Session note completion below 85%** — coordination breaking down
3. **Cash runway below 1.5 months** — financial emergency
4. **Cancellation/no-show rate above 15%** — service quality or scheduling problem
5. **Zero waitlist for 3+ consecutive weeks** — demand crisis

### Product-Market Fit Signal
Organic referral rate exceeding 40% of new client intake by Month 9.

---

## 7. Revised Assumption Register (Post-Phase 2)

| # | Assumption | Risk | Status |
|---|---|---|---|
| A1 | Parents will shift therapy spend to coordinated center | HIGH | Untested — pre-launch interviews needed |
| A2 | Coordination produces better retention + satisfaction (proxy for outcomes) | MEDIUM | Reframed as retention metric, not clinical proof |
| A3 | Schools will pay for training partnerships | HIGH | Untested — include cost-of-sale threshold |
| A4 | Can recruit 3-5 qualified specialists | MEDIUM | Untested — begin recruiting Month -3 |
| A5 | Physical center is correct starting model | LOW | **Validated (Phase 1+2)** |
| A6 | NFZ contracts viable within 18 months | MEDIUM | Untested — not pursuing for 18 months |
| A7 | Word-of-mouth sufficient for early acquisition | MEDIUM | Founding Families + Polecam programs designed |
| A8a | Warsaw market large enough (aggregate) | LOW | **Validated** |
| A8b | Sufficient demand in selected neighborhood | MEDIUM | Requires location-specific validation |
| A9 | Regulatory requirements navigable in 6 months | MEDIUM | Phase 3 input needed |
| A10 | B2B school channel creates referral flywheel | HIGH | Reframed as Year 2-3 strategic investment |
| A11 | Majority of clients enter as multi-modality (not single) | HIGH | New assumption — determines coordination positioning |
| A12 | Therapists will sustain coordination documentation | HIGH | New assumption — coordination is the differentiator AND the risk |
| A13 | Hybrid entity structure is worth the complexity | MEDIUM | Finance and Domain Expert agree — Legal Advisor to confirm |

---

*Phase 2 consolidated by the Orchestrator. All deliverables cross-validated through structured challenge round. See `debate-log.md` for full challenge and resolution record.*
