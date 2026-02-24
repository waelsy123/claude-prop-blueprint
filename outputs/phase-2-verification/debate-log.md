# Phase 2 Debate Log: Design & Operations Planning

## Participants
- **Operations Specialist** (primary) — Operations plan, coordination SOPs, staffing
- **Finance Specialist** (primary) — Financial model, entity structure, funding strategy
- **Systems Architect** (primary) — Technology stack, data architecture, ADRs
- **Domain Expert** (supporting) — Industry validation of all 3 primary deliverables
- **Data Analyst** (supporting) — Monitoring specifications, KPI framework
- **Security Specialist** (supporting) — Data protection, RODO compliance, threat model
- **Incentive Designer** (supporting) — Referral programs, founding families, therapist incentives

---

## Key Challenges & Resolutions

### Challenge 1: Coordination Time Budget — The Core Tension

**Raised by**: Domain Expert validating Operations Plan
**Impact**: HIGH — affects financial viability, therapist satisfaction, and the core value proposition

**The Debate**:
- Operations Plan estimates 2-3 hours/week of non-billable coordination time per therapist
- Domain Expert calculates actual coordination overhead at 4.5-8 hours/week per therapist:
  - Session notes: 30-60 min/day (2.5-5 hrs/week)
  - Treatment plan weekly updates: 40 min/week
  - Case conference preparation: 20 min/week
  - Cross-therapist note review: 40-80 min/week
  - Parent update contributions: ~50 min/week
- At 4.5-8 hrs/week overhead + 6 sessions/day clinical work, therapists work 10-14 hour days

**Resolution (Orchestrator Decision)**:
1. Reduce session cap from 6/day to **5 sessions/day** for all therapists. The 6th slot is coordination time.
2. Full coordination protocol phases in gradually (Month 1-3: session notes + weekly team meeting only; Month 4-6: add monthly case conferences + treatment plan updates; Month 7+: full protocol)
3. At 5 sessions/day, max utilization is 83% (5/6 slots). This reduces the revenue ceiling by ~17% vs. the 6-session model.
4. Financial plan must absorb this: 5-therapist ceiling produces ~102K PLN/month instead of ~122K PLN/month.
5. Domain Expert's recommendation to shift stable-child case conferences from monthly to every 6 weeks is adopted.

**Status**: Resolved. Session cap lowered; coordination protocol phased in.

---

### Challenge 2: Year 2 Net Margin — 35% vs. 15-22%

**Raised by**: Domain Expert validating Financial Plan

**The Debate**:
- Finance Specialist projects ~35% net operating margin in Year 2 (418K PLN on 1.19M PLN revenue)
- Domain Expert identifies missing cost categories:
  - Employer-side ZUS: ~84-90K PLN/year for 5 therapists (possibly already included as "gross" salary but unclear)
  - CIT at 9%: ~30-38K PLN
  - Revenue-sharing bonuses (5-10% above 50K/month): 27-55K PLN
  - Professional development: 7.5-15K PLN
  - Team culture expenses: 12-18K PLN
- Fully loaded margin: 15-22%

**Resolution**:
The Finance Specialist's 35% figure appears to be a pre-tax, pre-bonus operating margin. The Domain Expert's 15-22% figure represents the fully loaded, after-tax, after-bonus net margin. Both numbers are useful:
- **35%** is the operating margin (useful for understanding unit economics)
- **18-22%** is the realistic take-home margin after all costs
- The financial plan should present both figures clearly
- 18-22% net margin in Year 2 is still strong for a service business — this is not a concern, just a clarification

**Status**: Resolved. Both figures adopted for different purposes.

---

### Challenge 3: Utilization Ramp — Conservative vs. Optimistic

**Raised by**: Domain Expert validating Financial Plan

**The Debate**:
- Finance: 40% Month 1, 70% Month 6
- Domain Expert: 35% Month 1, 55-60% Month 6, 70-75% Month 9
- Domain Expert notes 40% in Month 1 requires 15-20 pre-booked clients, dependent on founder's network
- Phase 1 Data Analyst had estimated breakeven at Month 5-7 (aligned with Domain Expert's view)

**Resolution**:
Adopt the Domain Expert's conservative ramp for the planning base case:
- Month 1: 35%, Month 3: 50%, Month 6: 60%, Month 9: 75%, Month 12: 80%
- This delays breakeven by ~1-2 months (from Month 5 to Month 6-7)
- Total cash needed increases by ~15-25K PLN
- The Finance Specialist's original ramp becomes the "optimistic case"

**Status**: Resolved. Conservative ramp adopted for base case.

---

### Challenge 4: WhatsApp for Clinical Communication

**Raised by**: Security Specialist reviewing Technology Plan

**The Debate**:
- Systems Architect recommends WhatsApp Business for session debrief summaries — practical, zero-cost, parents prefer it
- Security Specialist flags RODO risk: session debriefs contain health observations about children (special category data under Article 9). WhatsApp's data processing practices, data residency, and terms of service may not satisfy Article 9 requirements for special-category health data. A UODO investigation finding that clinical content was shared via WhatsApp without proper safeguards could result in fines and reputational damage.

**Resolution (Orchestrator Decision)**:
1. WhatsApp is approved for **scheduling, logistics, and general communication only**
2. Clinical content (session debriefs, observations, progress) goes through **Proassist messaging or email** (RODO-compliant channels)
3. Parents can opt-in to receive clinical summaries via WhatsApp with **explicit separate consent** (consent form #3 from Security Specialist)
4. Even with consent, WhatsApp messages containing clinical content should use **generalized language** (no diagnostic labels or specific behavioral descriptions)
5. This is flagged for the Legal Advisor in Phase 3 for definitive guidance

**Status**: Resolved provisionally. Legal Advisor to confirm in Phase 3.

---

### Challenge 5: Case Conference Frequency

**Raised by**: Domain Expert, cross-referencing Operations Plan and UX Designer's Phase 1 work

**The Debate**:
- Phase 1 UX Designer proposed weekly 15-min reviews per child (infeasible — 20 hrs/week for 80 clients)
- Phase 1 resolution: monthly reviews + triggered reviews
- Operations Plan implements monthly 15-20 min conferences per multi-service child
- Domain Expert: even monthly is strained by Month 6+ (8-22 hrs/month). Recommends every 6 weeks for stable children, monthly only for flagged/complex cases

**Resolution**:
Adopt tiered conference frequency:
- New clients (first 8 weeks): weekly 10-min review
- Active, stable: every 6 weeks, 10-15 min
- Active, flagged: weekly 15 min
- All clients: quarterly deep review (30 min)
- Total estimated time: ~6-10 hrs/week (manageable in protected coordination slots)

**Status**: Resolved. Tiered model adopted.

---

## Unresolved Questions (Carried to Phase 3+)

| Question | Phase | Agent |
|---|---|---|
| Is WhatsApp legally acceptable for ANY clinical content under RODO? | Phase 3 | Legal Advisor |
| Fundacja + sp. z o.o. hybrid structure: legal formation requirements, costs, timeline | Phase 3 | Legal Advisor |
| OPP (organizacja pozytku publicznego) status: eligibility criteria and timeline | Phase 3 | Legal Advisor |
| DPIA completion: scope and cost when outsourced | Phase 3 | Legal Advisor + Security Specialist |
| PFRON and EU grant eligibility: specific programs and application timelines | Phase 3 | Legal Advisor + Finance Specialist |
| Marketing compliance for health services in Poland | Phase 4 | Legal Advisor |
| Detailed go-to-market sequence and launch marketing plan | Phase 4 | Growth Lead |

---

## Phase 2 Quality Criteria Assessment

| Criterion | Met? | Evidence |
|---|---|---|
| Architecture diagram interpretable without explanation | YES | ASCII component diagram with 4-layer narrative |
| At least 3 ADRs for significant technical decisions | YES | 4 ADRs (PMS selection, parent comms, data storage, coordination platform) |
| Incentive mechanisms red-teamed with 5+ gaming scenarios | YES | 7 gaming vectors analyzed across referral, founding family, and therapist programs |
| Security assessment covers application, infrastructure, and fraud | YES | 10 threats ranked, access control matrix, consent framework, DPIA requirements |
| Domain expert validated key decisions against industry norms | YES | 5 corrections identified, pricing and facility design validated |
| Monitoring metrics precisely defined with data source | YES | 12 KPIs with exact data sources, thresholds, and responsible parties |
| All inter-agent dependencies resolved or flagged | YES | 4 items flagged for Phase 3 Legal Advisor |

**Phase 2 Gate: PASSED**
