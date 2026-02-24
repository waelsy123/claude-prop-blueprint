# Growth Metrics Framework & Experiment Backlog

*Prepared by: Data Analyst*
*Phase: 4 — Growth & Adoption Strategy*

---

## Executive Summary

This document translates the Phase 2 monitoring specifications into an actionable growth framework. It adapts the AARRR (pirate metrics) funnel to a pediatric therapy center context, defines cohort analysis methodology, specifies an analytics instrumentation plan, and provides an experiment backlog of 10 prioritized experiments designed to optimize the center's growth from Month 1 through Month 24.

The core insight: **therapy center growth is not a traditional SaaS funnel.** Families do not "sign up" — they inquire, evaluate, build trust, commit, and then either stay for years or drop off within weeks. The funnel is slower (weeks, not minutes), the activation moment is deeper (third session, not first login), and retention is measured in months of continuous attendance, not daily active use. The metrics below reflect this reality.

---

## 1. AARRR Funnel (Adapted for Physical Therapy Center)

### 1.1 Awareness

**Question**: How many families in Warsaw know the center exists?

| Metric | Definition | Data Source | Frequency |
|--------|-----------|-------------|-----------|
| **Google My Business Profile Views** | Number of times the center's GMB listing was viewed (search + maps) | GMB Insights dashboard | Weekly |
| **Website Unique Visitors** | Unique visitors to the center's website | Google Analytics | Weekly |
| **Social Media Reach** | Total impressions across Facebook and Instagram | Meta Business Suite | Weekly |
| **Inbound Inquiry Volume** | Total first-contact inquiries (phone, WhatsApp, website form) | Google Sheet Inquiry Log | Weekly |
| **Referral Source Distribution** | % breakdown of how families first heard about the center | Google Sheet Inquiry Log ("How did you hear about us?") | Monthly |

**Key ratios**:
- Website visit-to-inquiry rate = Inquiries / Website visitors (target: >5%)
- GMB view-to-action rate = GMB actions (calls, directions, website clicks) / GMB views (target: >8%)

**Why these matter**: Awareness metrics tell the founder whether marketing spend is generating visibility. But awareness without conversion is vanity — the real signal is whether awareness translates into inquiries (see Acquisition below).

### 1.2 Acquisition

**Question**: How many inquiring families convert to a first appointment?

| Metric | Definition | Data Source | Target |
|--------|-----------|-------------|--------|
| **Inquiry-to-Booking Rate** | % of inquiries that result in a scheduled first consultation | Inquiry Log (status column) | >60% |
| **Lead Response Time** | Median time between first inquiry and staff response (call/WhatsApp reply) | Inquiry Log (inquiry timestamp vs. first response timestamp) | <2 hours during business hours |
| **Cost per Acquisition (CPA)** | Total monthly marketing spend / number of new clients who attend their first session | Marketing spend tracker + Proassist new client count | <200 PLN (Month 1-6), <150 PLN (Month 7+) |
| **Channel CPA** | CPA broken down by channel: Google Ads, Facebook/Instagram, organic referral, pediatrician referral, school referral | Inquiry Log (source column) + marketing spend by channel | Varies by channel |
| **First Consultation Show Rate** | % of booked first consultations where the family actually attends | Proassist scheduling | >85% |

**Key insight**: In therapy centers, the conversion bottleneck is almost always **response time**. Parents calling about their child's developmental concerns are anxious and motivated — if they do not get a callback within hours, they call the next center on their list. Lead response time is the single highest-leverage acquisition metric.

### 1.3 Activation

**Question**: When does a family become truly "activated" (committed to the center)?

**Proposed activation event**: A family is "activated" when they complete **3 therapy sessions within their first 21 days** of enrollment. This threshold reflects the point where (a) the child has adapted to the therapist and environment, (b) the parent has seen enough to trust the process, and (c) the scheduling habit has formed.

| Metric | Definition | Data Source | Target |
|--------|-----------|-------------|--------|
| **Activation Rate** | % of new families who complete 3 sessions within 21 days of their first session | Proassist — first 3 session dates per new client | >70% |
| **Time-to-First-Session** | Calendar days between initial consultation and first therapy session | Proassist — consultation date vs. first therapy date | <7 days |
| **Consent & Intake Completion Rate** | % of families who complete all required intake forms and consent documents before or at the first session | Proassist or coordinator tracking | >95% |
| **Initial Treatment Plan Delivery** | % of families who receive a written initial treatment plan within 14 days of first session | Google Drive — treatment plan "created" date | >90% |

**Why 3 sessions, not 1**: The first session is not diagnostic of commitment — many families attend once and never return (curiosity, insurance check, comparison shopping). By session 3, the family has invested real time and money. Activation rate predicts 90-day retention far better than first-session attendance.

### 1.4 Retention

**Question**: How many activated families continue therapy month-over-month?

| Metric | Definition | Data Source | Target |
|--------|-----------|-------------|--------|
| **Session Continuity Rate** | % of active families in Month N who attend at least 1 session in Month N+1 | Proassist — monthly active client comparison | >90% (excluding summer) |
| **30-Day Retention** | % of a monthly intake cohort still active 30 days after first session | Proassist — cohort tracking | >90% |
| **60-Day Retention** | % of cohort active at 60 days | Same | >80% |
| **90-Day Retention** | % of cohort active at 90 days | Same | >75% |
| **180-Day Retention** | % of cohort active at 180 days | Same | >65% |
| **Churn Rate** | % of active clients in trailing 30 days who become inactive (no session in next 45 days) | Proassist + coordinator follow-up | <8% monthly |
| **Churn Reason Distribution** | Categorized reasons: completed therapy, financial, scheduling, dissatisfaction, therapist departure, relocation, unknown | Coordinator exit interviews | Tracked monthly |
| **Seasonal Churn Adjustment** | Separate churn analysis for June-August (summer) and December (holidays) vs. standard months | Same data, filtered by period | Summer: allow up to 20% temporary churn |

**Retention is the single most important growth metric.** The center's revenue model depends on families staying for 6-12+ months of weekly sessions. A 5-percentage-point improvement in 90-day retention has a larger revenue impact than a 20% increase in new inquiries.

### 1.5 Revenue

**Question**: How much does each family contribute, and is unit economics healthy?

| Metric | Definition | Data Source | Target |
|--------|-----------|-------------|--------|
| **Average Revenue per Family per Month (ARPU)** | Total therapy + diagnostic revenue / active family count | Proassist invoicing / active client count | >750 PLN/month |
| **Lifetime Value (LTV)** | ARPU x Average client lifespan in months | Calculated from ARPU and retention curves | >6,000 PLN |
| **LTV:CPA Ratio** | LTV / Cost per Acquisition | Calculated | >10:1 |
| **Diagnostic Package Conversion Rate** | % of therapy families who also purchase a diagnostic package | Proassist — cross-reference therapy clients and diagnostic clients | >15% of therapy families |
| **Multi-Service Rate** | % of families using 2+ therapy modalities (e.g., SI + speech) | Proassist — count service types per client | >40% |
| **Revenue per Available Session Slot** | Total therapy revenue / total available session slots in the month | Proassist schedule capacity vs. invoicing | Target increases with utilization ramp |

**Key insight**: Multi-service families are the highest-value segment. They generate 2-3x the revenue of single-service families, have higher retention (switching costs are higher), and are more likely to refer (they perceive the center as comprehensive, not just "a speech therapist"). Growing the multi-service rate is a revenue multiplier.

### 1.6 Referral

**Question**: Do existing families bring in new families?

| Metric | Definition | Data Source | Target |
|--------|-----------|-------------|--------|
| **Organic Referral Rate** | % of new clients who cite an existing client, parent, school, or pediatrician as their source | Inquiry Log — "How did you hear about us?" | Month 1-6: >20%; Month 7-12: >35%; Month 13+: >40% |
| **Viral Coefficient** | Average number of new families each existing family refers per year | Inquiry Log — link referral source to referring family | >0.3 (each 10 families generate 3 new families/year) |
| **Net Promoter Score (NPS)** | Standard NPS methodology (0-10 scale, % Promoters - % Detractors) | Google Forms quarterly survey via WhatsApp | >50 |
| **Google Review Rate** | % of families who leave a Google review within 3 months of starting therapy | GMB review count / cumulative client count | >25% |
| **Google Review Score** | Average star rating on Google My Business | GMB dashboard | >4.7 |
| **Pediatrician Referral Rate** | % of new clients referred by a pediatrician or developmental pediatrician | Inquiry Log — source column, filtered for medical referrals | >10% by Month 6 |

**Product-Market Fit signal (from Phase 2)**: Organic referral rate >40% by Month 9. This is the single most important indicator that the center is delivering real value — families do not refer other families to mediocre therapy centers. Hitting this target means the center can reduce paid marketing spend and grow organically.

---

## 2. Metrics Dashboard Specification

### 2.1 Dashboard Layers

The growth dashboard extends the Phase 2 operational dashboard (which covers daily/weekly/monthly operational KPIs). Growth metrics require a separate "Growth" tab in the master Google Sheet.

| Layer | Metrics | Review Cadence | Reviewer |
|-------|---------|---------------|----------|
| **Daily Pulse** | Sessions completed, no-shows, new inquiries received, lead response time | Daily (5 min check by admin) | Admin |
| **Weekly Growth Review** | Inquiry volume trend, inquiry-to-booking rate, activation rate (trailing 3 weeks), weekly utilization, waitlist size | Monday AM (15 min by coordinator) | Coordinator + Founder |
| **Monthly Growth Board** | Full AARRR funnel metrics, cohort retention curves, ARPU, LTV estimate, CPA by channel, referral rate, NPS (quarterly), revenue per therapist | First Monday of month (45 min) | Founder |
| **Quarterly Strategic Review** | Cohort survival analysis, LTV trend, channel ROI analysis, experiment results, benchmark progress vs. targets | First week of quarter (2 hours) | Founder + Coordinator |

### 2.2 Growth Dashboard Tab Structure (Google Sheet)

```
Tab: GROWTH FUNNEL
  Row 1-5: Current month AARRR snapshot (one column per stage)
    Awareness: GMB views, website visits, inquiry count
    Acquisition: Booking rate, CPA, lead response time
    Activation: Activation rate, time-to-first-session
    Retention: Session continuity, 30/60/90-day retention
    Revenue: ARPU, multi-service rate, diagnostic conversion
    Referral: Referral rate, NPS, Google review score
  Row 7+: 12-month trend charts for each stage

Tab: COHORT RETENTION
  Matrix: rows = intake month, columns = months since start
  Color-coded cells (green/yellow/red per Phase 2 thresholds)
  Separate sub-sections for: All clients, Therapy-only, Diagnostic+Therapy, By referral source

Tab: EXPERIMENT LOG
  Columns: Experiment name, Hypothesis, Start date, End date, Status,
           Success metric, Baseline, Result, Decision, Notes
  One row per experiment

Tab: CHANNEL PERFORMANCE
  Columns: Channel, Monthly spend, Inquiries, Bookings, CPA,
           3-month LTV of clients from channel
  Rows: Google Ads, Facebook/Instagram, Organic referral,
        Pediatrician referral, School referral, Other
```

### 2.3 Data Sources by Metric

| Metric Category | Primary Source | Manual vs. Automated | Collection Effort |
|----------------|---------------|---------------------|-------------------|
| Awareness (GMB, website) | GMB Insights, Google Analytics | Semi-automated (manual export weekly) | 10 min/week |
| Acquisition (inquiry funnel) | Google Sheet Inquiry Log | Manual entry per inquiry | Ongoing (part of admin workflow) |
| Activation | Proassist session data | Manual calculation weekly | 15 min/week |
| Retention (cohorts) | Proassist session data | Manual calculation monthly | 1 hour/month |
| Revenue | Proassist invoicing | Semi-automated (monthly export) | 30 min/month |
| Referral | Inquiry Log + GMB + Survey | Manual (inquiry log) + semi-automated (survey) | 15 min/month + quarterly survey |

---

## 3. Cohort Analysis Design

### 3.1 Primary Cohort: Monthly Intake Cohort

Every family is assigned to the cohort of the calendar month in which they attended their first therapy session (not consultation — first actual therapy).

**What to track per cohort**:
- Size (number of families entering that month)
- 30/60/90/180/365-day retention rates
- Activation rate (3 sessions in 21 days)
- Average sessions per family per month
- Revenue per family per month
- Churn reasons distribution
- Referral rate (did families in this cohort refer others?)

### 3.2 Secondary Segmentation Dimensions

Beyond the monthly cohort, segment families along these dimensions to identify which segments have the best retention and highest LTV:

| Segment | Definition | Why It Matters |
|---------|-----------|----------------|
| **Service Type: Therapy-Only** | Families using only therapy sessions (SI, speech, psychology) | Baseline segment; compare against diagnostic+therapy |
| **Service Type: Diagnostic + Therapy** | Families who completed a diagnostic package AND enrolled in ongoing therapy | Hypothesis: diagnostic families have higher retention because the assessment creates commitment |
| **Multi-Modal** | Families using 2+ therapy modalities | Hypothesis: higher retention due to perceived comprehensiveness and higher switching costs |
| **Single-Modal** | Families using only 1 therapy modality | Compare retention against multi-modal |
| **Referral Source: Organic** | Families referred by another family | Hypothesis: organic referrals have higher retention (pre-sold by trusted source) |
| **Referral Source: Paid** | Families acquired through Google Ads or social media ads | Compare CPA and LTV against organic |
| **Referral Source: Professional** | Families referred by a pediatrician, school, or other professional | Hypothesis: professional referrals have higher activation rate (medical authority endorsement) |
| **Child Age: 0-3** | Early intervention families | Track separately — different therapy duration expectations |
| **Child Age: 4-7** | Preschool/early school age | Largest expected segment |
| **Child Age: 8-12** | School age | May have different retention patterns |

### 3.3 Cohort Analysis Template

```
COHORT RETENTION MATRIX (All Clients)

Cohort      Size   Act%   M1     M2     M3     M4     M5     M6
Jan 2026     12    67%   100%    92%    83%    79%    75%    71%
Feb 2026     15    73%   100%    93%    87%    ...
Mar 2026     18    78%   100%    ...
...

COHORT RETENTION MATRIX (Multi-Modal Only)

Cohort      Size   Act%   M1     M2     M3     M4     M5     M6
Jan 2026      5    80%   100%    96%    92%    88%    ...
...
```

### 3.4 Cohort Comparison Rules

1. **Minimum cohort size for statistical validity**: Do not draw conclusions from cohorts smaller than 10 families. For smaller cohorts, aggregate 2-3 months.
2. **Seasonal adjustment**: Summer cohorts (July-August intake) will have artificially depressed retention because families take vacations. Track these cohorts separately and compare against their post-summer re-engagement rate.
3. **Trend detection**: If 3 consecutive monthly cohorts show declining 30-day retention (each lower than the previous), this is a systemic problem — not random variation. Investigate immediately.

---

## 4. Experiment Backlog

Each experiment follows a structured format: hypothesis, method, success metric, decision criteria, priority (P1 = run immediately, P2 = run in Month 3-6, P3 = run in Month 6+), and estimated timeline.

### Experiment 1: Same-Day Lead Response vs. Standard Response Time

| Attribute | Detail |
|-----------|--------|
| **Hypothesis** | Responding to inquiries within 1 hour during business hours will increase the inquiry-to-booking rate by at least 15 percentage points compared to the current response pattern |
| **Method** | For 4 weeks, coordinator prioritizes inquiry responses above all other tasks during 9:00-17:00. Log exact response time for each inquiry. Compare booking rate for <1hr responses vs. >2hr responses. |
| **Success Metric** | Inquiry-to-booking rate |
| **Baseline** | Current inquiry-to-booking rate (measured during first 4 weeks of operation) |
| **Decision Criteria** | If <1hr responses show >60% booking rate vs. <50% for >2hr responses: formalize the response time SOP and hire additional admin support if needed to maintain it |
| **Priority** | **P1** — Run from Month 1 |
| **Timeline** | 4 weeks of data collection, 1 week of analysis |

### Experiment 2: Free 15-Minute Phone Consultation vs. Paid Initial Consultation

| Attribute | Detail |
|-----------|--------|
| **Hypothesis** | Offering a free 15-minute phone consultation (founder or coordinator) before scheduling a paid initial consultation will increase the inquiry-to-first-session conversion rate by at least 10 percentage points |
| **Method** | Alternate weeks: Week A offers free phone consultation first, Week B goes directly to booking a paid initial consultation (100 PLN). Track conversion from inquiry to first therapy session for each group. |
| **Success Metric** | Inquiry-to-first-therapy-session rate (not just booking — actual attendance) |
| **Baseline** | Standard paid initial consultation conversion rate |
| **Decision Criteria** | If free phone consultation group converts at >50% (inquiry to first therapy session) vs. <40% for direct booking: adopt free phone consultation as standard. Also calculate net revenue impact (lost 100 PLN consultation fee vs. gained therapy revenue from higher conversion). |
| **Priority** | **P1** — Run from Month 2 |
| **Timeline** | 6 weeks (3 alternating 2-week periods), 1 week analysis |

### Experiment 3: WhatsApp Appointment Reminders vs. SMS Reminders

| Attribute | Detail |
|-----------|--------|
| **Hypothesis** | Sending appointment reminders via WhatsApp Business (with interactive confirmation buttons) 24 hours before appointments will reduce no-show rate by at least 3 percentage points compared to standard SMS reminders |
| **Method** | For families who use WhatsApp (expected >80% of parents): send reminders via WhatsApp with "Confirm / Reschedule" buttons. For remaining families or control group: use standard SMS. Compare no-show rates. |
| **Success Metric** | No-show rate |
| **Baseline** | Overall no-show rate from first 2 months |
| **Decision Criteria** | If WhatsApp group no-show rate is <5% vs. >8% for SMS group: standardize WhatsApp reminders for all families. Also track: does WhatsApp increase same-day cancellations (which is better than no-shows but still a utilization problem)? |
| **Priority** | **P1** — Run from Month 2 |
| **Timeline** | 8 weeks of data collection |

### Experiment 4: Block Scheduling (Multi-Service Same Day) vs. Separate Days

| Attribute | Detail |
|-----------|--------|
| **Hypothesis** | Offering families the option to schedule 2 therapy types on the same day (e.g., SI at 10:00 + speech at 11:00) will improve session continuity rate by at least 5 percentage points and increase multi-service enrollment by 10 percentage points |
| **Method** | When a family enrolls in 2+ therapy types, offer block scheduling as an option. Track which families choose block vs. separate days. Compare retention and attendance at 90 days. |
| **Success Metric** | (1) 90-day retention rate, (2) Session attendance rate, (3) Multi-service enrollment rate |
| **Baseline** | Retention and attendance rates for multi-service families on separate days |
| **Decision Criteria** | If block-scheduled families show >80% 90-day retention vs. <70% for separate-day families: proactively offer block scheduling to all multi-service families and adjust room scheduling to accommodate. |
| **Priority** | **P2** — Run from Month 3 (need enough multi-service families to compare) |
| **Timeline** | 12 weeks of data collection (need 90-day retention data) |

### Experiment 5: Post-Session Parent Micro-Update vs. No Update

| Attribute | Detail |
|-----------|--------|
| **Hypothesis** | Sending parents a 2-3 sentence WhatsApp message after each therapy session summarizing what was worked on will increase 30-day retention by at least 5 percentage points |
| **Method** | Therapists send a brief, templated WhatsApp message to parents within 1 hour of each session (e.g., "Today we worked on [activity]. [Child's name] showed progress in [area]. Next session we'll continue with [focus]."). Alternate: 2 therapists do this, 1 therapist does not. Compare retention and parent satisfaction across groups. |
| **Success Metric** | (1) 30-day retention, (2) Post-intake satisfaction scores, (3) Referral rate from participating families |
| **Baseline** | Retention and satisfaction for clients without post-session updates |
| **Decision Criteria** | If micro-update families show measurably higher retention or satisfaction AND therapist reports the update takes <3 min/session: standardize. If therapist burden is too high (>5 min or complaints): simplify template or discontinue. |
| **Priority** | **P2** — Run from Month 3 |
| **Timeline** | 8 weeks of data collection |

### Experiment 6: Pediatrician Referral Program

| Attribute | Detail |
|-----------|--------|
| **Hypothesis** | Visiting 10 local pediatricians with a center information packet and establishing a formal referral relationship will generate at least 5 new client inquiries per month from pediatrician referrals within 3 months |
| **Method** | Founder visits 10 pediatricians in the center's district (Bielany or Ursynow) with a professional information packet (center overview, services, therapist credentials, referral process). Offer pediatricians a quarterly summary report on referred patients (with parent consent). Track all inquiries citing a pediatrician referral. |
| **Success Metric** | (1) Number of pediatrician-referred inquiries per month, (2) Conversion rate of pediatrician referrals vs. other channels |
| **Baseline** | Pediatrician referral volume before outreach (likely near zero) |
| **Decision Criteria** | If >5 inquiries/month from pediatrician referrals by Month 3 post-outreach: expand to 20 pediatricians. If <2 inquiries/month: survey pediatricians for feedback on why they are not referring. |
| **Priority** | **P2** — Run from Month 3 |
| **Timeline** | 12 weeks from first pediatrician visit to evaluation |

### Experiment 7: Google Review Solicitation Timing

| Attribute | Detail |
|-----------|--------|
| **Hypothesis** | Asking families for a Google review at Week 4 of therapy (after trust is established) will generate a higher response rate and higher average rating than asking at Week 1 (after first session) |
| **Method** | Group A: Coordinator sends a WhatsApp message with Google review link after the family's first session. Group B: Coordinator sends the same message after the family's 4th session (approximately Week 4). Compare response rate and average star rating. |
| **Success Metric** | (1) Review submission rate (% who leave a review), (2) Average star rating |
| **Baseline** | No solicitation baseline (organic review rate) |
| **Decision Criteria** | If Week 4 group has >30% review rate with average >4.7 stars: standardize Week 4 solicitation for all families. If Week 1 group performs equally well: adopt Week 1 (faster review accumulation). |
| **Priority** | **P2** — Run from Month 4 |
| **Timeline** | 8 weeks |

### Experiment 8: Diagnostic Package as Entry Point vs. Therapy-First

| Attribute | Detail |
|-----------|--------|
| **Hypothesis** | Families who start with a diagnostic package before beginning therapy will have higher 90-day therapy retention (>80%) compared to families who start therapy directly (expected ~75%), because the diagnostic process builds trust, clarifies the child's needs, and creates emotional commitment |
| **Method** | This is an observational study (not randomized — families self-select). Track two naturally occurring groups: (A) families who complete a diagnostic package and then enroll in therapy, (B) families who enroll in therapy without a diagnostic package. Compare activation rate, 90-day retention, multi-service rate, and ARPU. |
| **Success Metric** | (1) 90-day retention, (2) ARPU, (3) Multi-service enrollment rate |
| **Baseline** | Therapy-first families' 90-day retention and ARPU |
| **Decision Criteria** | If diagnostic-first families show >10pp higher retention AND higher ARPU: actively promote diagnostic packages as the recommended entry point for all new families. If no difference: diagnostic packages remain available but not positioned as an entry point. |
| **Priority** | **P3** — Analyze from Month 6 (need diagnostic service running and 90 days of data) |
| **Timeline** | Ongoing observational — first analysis at Month 6, updated quarterly |

### Experiment 9: Parent Workshop as Acquisition Funnel

| Attribute | Detail |
|-----------|--------|
| **Hypothesis** | Hosting a free monthly parent workshop ("Understanding Your Child's Sensory Needs" or similar topic) will generate at least 3 new client inquiries per workshop from attendees who are not yet clients |
| **Method** | Host 1 free workshop per month (Saturday morning, 90 min, at the center). Promote via social media, GMB, and local parenting groups. Limit to 15 attendees. Track which attendees subsequently inquire about therapy services. |
| **Success Metric** | (1) Workshop attendee-to-inquiry conversion rate, (2) CPA for workshop-acquired clients (workshop hosting cost / new clients) |
| **Baseline** | No workshops baseline |
| **Decision Criteria** | If >20% of non-client attendees inquire about services within 2 weeks: continue monthly workshops. If CPA is lower than Google Ads CPA: shift marketing budget toward workshops. If <10% conversion: discontinue or redesign format. |
| **Priority** | **P3** — Run from Month 6 |
| **Timeline** | 3 workshops (3 months), then evaluate |

### Experiment 10: Cancellation Recovery Protocol

| Attribute | Detail |
|-----------|--------|
| **Hypothesis** | Implementing a structured follow-up protocol for families who cancel or no-show (WhatsApp message within 4 hours, phone call within 24 hours, rescheduling offer within 48 hours) will recover at least 40% of cancellations into rescheduled sessions |
| **Method** | For 6 weeks, coordinator follows the structured protocol for every cancellation and no-show. Track: (1) recovery rate (% of cancellations rescheduled within 7 days), (2) impact on monthly no-show rate, (3) coordinator time investment. Compare against the 6 weeks prior to protocol implementation. |
| **Success Metric** | (1) Cancellation recovery rate, (2) Monthly no-show rate, (3) Coordinator time per recovery attempt |
| **Baseline** | Pre-protocol cancellation recovery rate and no-show rate |
| **Decision Criteria** | If >40% recovery rate AND coordinator time is <10 min per recovery: standardize the protocol. If recovery rate is high but time-intensive: simplify to WhatsApp-only follow-up. |
| **Priority** | **P1** — Run from Month 2 |
| **Timeline** | 6 weeks of structured protocol, 1 week analysis |

### Experiment Priority Summary

| Priority | Experiment | Run From |
|----------|-----------|----------|
| P1 | #1: Same-day lead response | Month 1 |
| P1 | #3: WhatsApp appointment reminders | Month 2 |
| P1 | #10: Cancellation recovery protocol | Month 2 |
| P1 | #2: Free phone consultation | Month 2 |
| P2 | #4: Block scheduling | Month 3 |
| P2 | #5: Post-session parent micro-update | Month 3 |
| P2 | #6: Pediatrician referral program | Month 3 |
| P2 | #7: Google review solicitation timing | Month 4 |
| P3 | #8: Diagnostic package as entry point | Month 6 |
| P3 | #9: Parent workshop as acquisition funnel | Month 6 |

---

## 5. Analytics Instrumentation Plan

### 5.1 Proassist (Practice Management System)

Proassist is the center's operational backbone. The following data points must be consistently captured to enable growth analytics:

| Data Point | Where in Proassist | Who Enters | When | Growth Metric It Feeds |
|-----------|-------------------|-----------|------|----------------------|
| Session status (completed/no-show/cancelled/late-cancel) | Scheduling module | Admin (end of day) | Daily | No-show rate, attendance rate, utilization |
| New client first visit date | Patient record | Auto (on first booking) | At booking | Cohort assignment, time-to-first-session |
| Service type per session | Scheduling/billing | Therapist or admin | Per session | Multi-service rate, ARPU, revenue mix |
| Session notes entered (yes/no) | EDM/notes module | Coordinator checks | Daily at 18:00 | Session notes completion rate |
| Client active/inactive status | Patient record | Coordinator flags monthly | Monthly | Active client count, churn identification |

**Configuration needed**:
- Enable session status tags (completed, no-show, late-cancel, client-cancel-24h+)
- Create custom fields for: referral source, number of modalities, intake cohort month
- Set up monthly export template for session data (CSV)

### 5.2 Google Analytics (Website)

| Tracking Element | Implementation | Metric It Feeds |
|-----------------|---------------|-----------------|
| Page views (all pages) | GA4 default | Website traffic, awareness |
| Session duration | GA4 default | Content engagement |
| Traffic source / medium | GA4 default + UTM tags on all paid links | Channel attribution |
| "Contact Us" form submission | GA4 event: `generate_lead` | Website-to-inquiry conversion |
| Phone number click | GA4 event: `click` on tel: link | Website-to-inquiry conversion |
| WhatsApp link click | GA4 event: `click` on WhatsApp link | Website-to-inquiry conversion |
| Service page views | GA4 pageview filtering | Service interest distribution |

**UTM Tag Standard**:
- Google Ads: `utm_source=google&utm_medium=cpc&utm_campaign=[campaign_name]`
- Facebook Ads: `utm_source=facebook&utm_medium=paid_social&utm_campaign=[campaign_name]`
- GMB posts: `utm_source=gmb&utm_medium=organic&utm_campaign=gmb_post`

### 5.3 Google My Business

| Metric | Where to Find | Frequency | Growth Metric It Feeds |
|--------|--------------|-----------|----------------------|
| Profile views (search + maps) | GMB Insights | Weekly | Awareness — local search visibility |
| Actions (calls, directions, website) | GMB Insights | Weekly | Awareness-to-action conversion |
| Review count and average rating | GMB Reviews | Weekly | Referral — social proof |
| Photo views | GMB Insights | Monthly | Content engagement |
| Search queries | GMB Insights | Monthly | What families are searching for |

### 5.4 Social Media (Facebook + Instagram)

| Metric | Where to Find | Frequency | Growth Metric It Feeds |
|--------|--------------|-----------|----------------------|
| Post reach (organic + paid) | Meta Business Suite | Weekly | Awareness |
| Engagement rate (likes + comments + shares / reach) | Meta Business Suite | Weekly | Content quality signal |
| Link clicks to website | Meta Business Suite | Weekly | Social-to-website conversion |
| Ad spend and CPC | Meta Ads Manager | Weekly (if running ads) | CPA by channel |
| Follower growth | Meta Business Suite | Monthly | Community building |

### 5.5 Google Sheet — Inquiry Log (Manual Tracking)

This is the single most important manual tracking system. Every first-contact inquiry gets a row.

| Column | Description | Example Values |
|--------|-----------|----------------|
| Date | Date of first contact | 2026-02-15 |
| Source | How the family found the center | Google search, Facebook ad, referral-parent, referral-pediatrician, referral-school, walk-in, other |
| Referring Family (if referral) | Name of referring family | Kowalski family |
| Contact Method | How they reached out | Phone, WhatsApp, website form, email |
| Inquiry Time | Time the inquiry was received | 10:30 |
| Response Time | Time of first staff response | 10:45 |
| Child Age | Age of child | 4 years |
| Primary Concern | What the parent is seeking | Sensory issues, speech delay, ASD diagnosis, behavior |
| Service Requested | What service was discussed | SI therapy, speech therapy, diagnostic package |
| Status | Current funnel stage | New, contacted, consultation-booked, consultation-completed, enrolled, declined, no-response |
| Consultation Date | Date of first consultation (if booked) | 2026-02-20 |
| First Therapy Date | Date of first therapy session (if enrolled) | 2026-02-25 |
| Decline Reason | If declined: why | Too expensive, too far, chose another center, waitlist too long, other |
| Notes | Free text | "Mother mentioned friend recommended us" |

### 5.6 Tracking Automation Roadmap

| Phase | What to Automate | How | When |
|-------|-----------------|-----|------|
| Day 1 | Nothing — all manual | Google Sheets + Proassist manual entry | Month 1 |
| Month 3 | WhatsApp reminder sending | WhatsApp Business API or manual templates | When volume exceeds 15 reminders/day |
| Month 6 | Weekly KPI calculation | Google Sheets formulas pulling from Proassist CSV exports | When coordinator time on calculations exceeds 2 hours/week |
| Month 9 | Inquiry log auto-population | Google Forms for website inquiries auto-populating the Inquiry Log sheet | When website inquiries exceed 10/week |
| Month 12+ | Dashboard auto-refresh | Consider Proassist API integration or a lightweight BI tool (Google Looker Studio) if data volume justifies it | Only if manual tracking becomes unsustainable |

**Principle**: Start manual. Automate only when the manual process is proven, the data structure is stable, and the volume justifies the setup cost. Premature automation locks in bad data structures.

---

## 6. Benchmark Targets

### 6.1 AARRR Funnel Benchmarks

| Metric | Month 3 | Month 6 | Month 12 | Rationale |
|--------|---------|---------|----------|-----------|
| **GMB Profile Views/month** | 500 | 1,500 | 3,000 | New listing grows slowly; reviews and posts accelerate visibility |
| **Website Visitors/month** | 200 | 600 | 1,200 | Scales with SEO maturity and paid traffic |
| **Weekly Inquiries** | 5+ | 8+ | 10+ | Aligned with Phase 2 monitoring thresholds |
| **Inquiry-to-Booking Rate** | 50% | 60% | 65% | Improves as intake process is refined through experiments |
| **Lead Response Time (median)** | <4 hours | <2 hours | <1 hour | Requires coordinator availability improvements |
| **CPA (all channels)** | <250 PLN | <200 PLN | <150 PLN | Decreasing as organic referrals grow and paid efficiency improves |
| **Activation Rate** | 60% | 70% | 75% | Improves as onboarding process is refined |
| **30-Day Retention** | 85% | 90% | 92% | Approaches theoretical max as product quality stabilizes |
| **90-Day Retention** | 70% | 75% | 80% | Cohort quality improves as referrals grow |
| **Session Continuity Rate** | 85% | 90% | 92% | Directly correlated with service quality and scheduling convenience |
| **ARPU (PLN/family/month)** | 600 | 750 | 850 | Grows with multi-service adoption and pricing optimization |
| **Multi-Service Rate** | 25% | 35% | 45% | Grows as families add modalities and diagnostic packages mature |
| **Organic Referral Rate** | 15% | 25% | 40% | Phase 2 PMF signal: >40% by Month 9-12 |
| **NPS** | 40 | 50 | 55 | First survey at Month 3; improves as coordination model matures |
| **Google Reviews (cumulative)** | 10 | 30 | 60 | Critical for local SEO; aim for 5+/month steady state |
| **Google Review Average** | 4.8 | 4.7 | 4.7 | May dip slightly as volume grows; >4.5 is excellent |

### 6.2 Operational Benchmarks (Cross-Referenced with Phase 2)

| Metric | Month 3 | Month 6 | Month 12 | Source |
|--------|---------|---------|----------|--------|
| **Monthly Billable Sessions (MBS)** | 150+ | 250+ | 350+ | Phase 2 OMTM targets |
| **Utilization Rate** | 50% | 60% | 75-80% | Phase 2 ops plan |
| **Active Client Count** | 25+ | 50+ | 75+ | Phase 2 monitoring |
| **No-Show + Late Cancel Rate** | <12% | <10% | <8% | Improving via experiments #3 and #10 |
| **Revenue per Therapist/month** | 15,000 PLN | 17,000+ PLN | 17,000+ PLN | Phase 2 financial plan |

### 6.3 Financial Benchmarks

| Metric | Month 3 | Month 6 | Month 12 | Source |
|--------|---------|---------|----------|--------|
| **Monthly Revenue** | 40,000 PLN | 60,000 PLN | 85,000 PLN | Phase 2 financial plan |
| **Cost per Session** | <140 PLN | <130 PLN | <120 PLN | Improving with scale |
| **Gross Margin per Session** | 25% | 30% | 35%+ | Improving with utilization |
| **LTV:CPA Ratio** | 8:1 | 12:1 | 15:1+ | Growing as retention improves and CPA drops |
| **Diagnostic Package Revenue** | 0 PLN | 5,000+ PLN | 8,000+ PLN | Phase 2 financial plan |

---

## 7. Leading Indicators

### 7.1 Predictive Relationships

Each leading indicator below has a specific predictive relationship with a lagging outcome. The lead time tells the founder how far in advance the signal appears.

| Leading Indicator | Predicts | Lead Time | Mechanism |
|-------------------|----------|-----------|-----------|
| **Weekly inquiry volume** | Next month's new client count and revenue | 6-8 weeks | Inquiries today become consultations in 1-2 weeks and enrolled clients in 3-4 weeks, generating revenue from Week 5+ |
| **Lead response time** | Inquiry-to-booking conversion rate | 1-2 weeks | Slow responses lose families to competitors immediately; faster responses improve current-week booking rates |
| **Activation rate (3 sessions in 21 days)** | 90-day retention for the cohort | 8-12 weeks | Families who fail to activate rarely recover; low activation rate predicts future churn in the cohort |
| **No-show rate (weekly trend)** | Client disengagement and upcoming churn | 4-8 weeks | Rising no-shows precede formal churn by 4-8 weeks; families disengage gradually before stopping entirely |
| **Waitlist size** | Revenue ceiling and hiring needs | 4-12 weeks | Growing waitlist = capacity constraint that limits revenue; shrinking to zero = demand problem |
| **Session notes completion rate** | Coordination quality and parent communication quality | 2-4 weeks | Incomplete notes degrade case conferences, parent reports, and treatment plan quality in subsequent weeks |
| **Multi-service enrollment rate** | ARPU and retention in subsequent months | 4-8 weeks | Higher multi-service rate predicts higher per-family revenue and lower churn |
| **Google review velocity** | Organic inquiry volume in subsequent months | 4-8 weeks | More and better reviews improve GMB ranking and conversion from search; effects appear within weeks |
| **Post-intake satisfaction scores** | 30-day retention for recently-enrolled families | 2-4 weeks | Families dissatisfied at intake are unlikely to stay beyond 30 days |
| **Cash balance trajectory** | Financial survival, especially pre-summer | 4-8 weeks | Downward trajectory predicts cash crisis; must be intercepted before it becomes critical |

### 7.2 Leading Indicator Dashboard (Weekly Check)

The founder and coordinator should review these 7 leading indicators every Monday. Together, they provide 4-8 weeks of forward visibility.

| # | Indicator | Green | Yellow | Red | Data Source |
|---|-----------|-------|--------|-----|-------------|
| 1 | Weekly inquiry volume | At or above Phase 2 target | 50-75% of target | <50% of target | Inquiry Log |
| 2 | Median lead response time | <2 hours | 2-4 hours | >4 hours | Inquiry Log timestamps |
| 3 | Trailing 3-week activation rate | >70% | 55-70% | <55% | Proassist session dates |
| 4 | Weekly no-show rate | <5% | 5-10% | >10% | Proassist scheduling |
| 5 | Waitlist size | 3-10 families | 0-2 or 11-20 | 0 for 3+ weeks or >20 | Waitlist tracker |
| 6 | Session notes completion | >95% | 85-95% | <85% | Proassist notes check |
| 7 | Cash balance vs. reserve target | Above target | 75-100% of target | <75% of target | Bank statement |

**Decision rule**: If 2+ indicators are yellow simultaneously, schedule a focused review within 48 hours. If any indicator is red, take action within 24 hours per the Phase 2 anomaly detection response protocols.

### 7.3 Predictive Model (Simplified)

For a center without sophisticated analytics tools, these rules of thumb translate leading indicators into revenue forecasts:

1. **Next month's new clients** = This month's inquiries x inquiry-to-booking rate x first-consultation show rate. If inquiries drop 30%, expect new clients to drop 30% in 6-8 weeks.
2. **Next month's active clients** = This month's active clients x (1 - monthly churn rate) + next month's new clients. A rising churn rate compresses the active base even if acquisition is healthy.
3. **Next month's revenue** = Projected active clients x ARPU. If ARPU is stable, revenue is driven entirely by the active client count.
4. **Breakeven timing** = When monthly revenue exceeds monthly costs. Use the Phase 2 financial plan as the baseline; adjust based on actual ramp speed. If utilization is 10pp below plan at Month 3, breakeven slides by approximately 2 months.

---

## Appendix: Metric Definitions Glossary

| Term | Definition |
|------|-----------|
| **Active client** | A unique client (family) who attended at least 1 therapy session in the trailing 30 days |
| **Activated client** | A new client who completed 3 therapy sessions within 21 days of their first session |
| **Churned client** | A previously active client who has not attended a session in 45+ days and has not rescheduled |
| **Cohort** | All clients whose first therapy session occurred in the same calendar month |
| **Session continuity** | % of active clients in Month N who also attend at least 1 session in Month N+1 |
| **ARPU** | Average Revenue Per User (family) per month = Total revenue / active client count |
| **LTV** | Lifetime Value = ARPU x average client lifespan in months |
| **CPA** | Cost Per Acquisition = Total marketing spend / new clients who attend first therapy session |
| **Activation rate** | % of new clients in a period who achieve the activation threshold (3 sessions in 21 days) |
| **Viral coefficient** | Average number of new clients each existing client refers per year |
| **Multi-service rate** | % of active families using 2+ distinct therapy modalities |
| **OMTM** | One Metric That Matters = Monthly Billable Sessions (MBS), as defined in Phase 2 |

---

*Growth Metrics Framework produced by the Data Analyst. This document should be used alongside the Phase 2 Monitoring Specifications — it extends, not replaces, that operational monitoring system. Start with the P1 experiments immediately, track the leading indicators weekly, and let the data guide decisions rather than assumptions.*
