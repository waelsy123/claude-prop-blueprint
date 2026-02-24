# Monitoring Specifications: Therapy & Diagnosis Center for Children with Special Needs

*Prepared by: Data Analyst*
*Phase: 2 — Verification & Planning*

---

## Executive Summary

This document defines the measurement infrastructure for the therapy center's first 24 months. It specifies every KPI the founder should track, the exact data source for each metric, threshold-based alerting (green/yellow/red), and responsibility assignments for data collection.

The monitoring philosophy: **measure what drives decisions, not what looks impressive on a dashboard.** Every metric below has an explicit action trigger — if a number crosses into yellow or red territory, the founder knows what to do next. Metrics without action triggers are vanity metrics and have been excluded.

The system is designed around the center's actual technology stack (Proassist + Google Sheets + manual tracking), not hypothetical BI tools. It can be operated by the care coordinator with 3-4 hours/week of dedicated monitoring time.

---

## 1. Operational Dashboard

The founder should see these 12 KPIs organized into a single Google Sheet dashboard with three tabs: Daily View, Weekly View, and Monthly View. Each metric includes a conditional-formatting rule that colors the cell green, yellow, or red based on the thresholds below.

### 1.1 Daily KPIs (Check Every Business Day)

| # | KPI | Definition | Data Source | Green | Yellow | Red | Update Frequency |
|---|-----|-----------|-------------|-------|--------|-----|-----------------|
| 1 | **Sessions Completed Today** | Number of therapy sessions delivered across all therapists and rooms, excluding no-shows and late cancellations | Proassist scheduling (end-of-day export or manual count) | Within 10% of day's scheduled sessions | 10-20% below scheduled | >20% below scheduled or <60% of daily capacity | Daily, by admin at close |
| 2 | **No-Show / Late Cancellation Count** | Number of sessions where the client did not appear or cancelled with <24h notice | Proassist scheduling (mark as no-show) | 0-1 per day | 2-3 per day | 4+ per day | Daily, by admin at close |
| 3 | **Same-Day Session Notes Completion** | % of completed sessions where the therapist entered session notes in Proassist before leaving for the day | Proassist EDM — care coordinator checks at 18:00 | 100% | 85-99% | <85% | Daily, by care coordinator |

### 1.2 Weekly KPIs (Review Every Monday Morning)

| # | KPI | Definition | Data Source | Green | Yellow | Red | Update Frequency |
|---|-----|-----------|-------------|-------|--------|-----|-----------------|
| 4 | **Weekly Utilization Rate** | (Total sessions completed in the week) / (Total available session slots across all therapists and rooms) x 100 | Proassist scheduling — calculate from weekly schedule vs. actuals. Available slots = therapists x working days x 6 slots/day. | Month 1-3: 40-55%; Month 4-6: 55-70%; Month 7+: 70-80% | 10-15pp below target range | >15pp below target range OR >85% (burnout risk) | Weekly, by admin |
| 5 | **New Client Inquiries** | Number of first-contact inquiries received (phone, WhatsApp, website form) during the week | Manual tracking by admin/coordinator in a Google Sheet log. Every inquiry gets a row: date, source, child age, service requested, outcome. | Month 1-3: 5+/week; Month 4-6: 8+/week; Month 7+: 10+/week | 50-75% of target | <50% of target | Weekly, by coordinator |
| 6 | **Inquiry-to-Consultation Conversion** | % of inquiries from the previous 2 weeks that have been scheduled for an initial consultation | Google Sheet inquiry log — track status of each inquiry | >60% | 40-60% | <40% | Weekly, by coordinator |
| 7 | **Waitlist Size** | Number of families waiting for a therapy slot who have been screened and want to start | Manual tracking in Google Sheet or Proassist waitlist module | 3-10 families (healthy demand signal) | 0-2 (demand concern) or 11-20 (capacity concern) | 0 sustained for 3+ weeks (demand crisis) or >20 (capacity crisis — hire now) | Weekly, by coordinator |

### 1.3 Monthly KPIs (Review First Monday of Each Month)

| # | KPI | Definition | Data Source | Green | Yellow | Red | Update Frequency |
|---|-----|-----------|-------------|-------|--------|-----|-----------------|
| 8 | **Monthly Billable Sessions (MBS)** | Total therapy sessions completed and billable in the calendar month, across all therapists and modalities | Proassist scheduling — monthly export, filter by completed sessions | Month 1-3: 150+; Month 4-6: 250+; Month 7-12: 350+; Month 13+: 450+ | 15-25% below target | >25% below target | Monthly, by admin |
| 9 | **Active Client Count** | Number of unique clients who attended at least 1 session in the trailing 30 days | Proassist patient records — filter by last visit date | Month 1-3: 25+; Month 4-6: 50+; Month 7-12: 75+; Month 13+: 100+ | 15-25% below target | >25% below target | Monthly, by coordinator |
| 10 | **Revenue per Therapist** | Total therapy revenue for the month / number of active therapists (FTE-adjusted for part-time or B2B contractors) | Proassist invoicing (revenue) / headcount (manual) | >17,000 PLN/therapist/month | 12,000-17,000 PLN | <12,000 PLN | Monthly, by founder |
| 11 | **Cancellation & No-Show Rate** | (No-shows + late cancellations) / (Total scheduled sessions) x 100 for the month | Proassist scheduling — tag cancelled and no-show sessions | <10% | 10-15% | >15% | Monthly, by admin |
| 12 | **Organic Referral Rate** | % of new clients in the month who cited an existing client, parent, school, or pediatrician referral (no paid advertising) as their source | Google Sheet inquiry log — referral source field. "How did you hear about us?" question at first contact. | Month 1-6: >20%; Month 7-12: >35%; Month 13+: >40% | 10-20pp below target | >20pp below target | Monthly, by coordinator |

---

## 2. Financial Health Metrics

These metrics are tracked in a dedicated "Financial Dashboard" tab in the center's master Google Sheet. The founder reviews them monthly; the external accountant provides verified figures quarterly.

### 2.1 Cash Flow Metrics

| Metric | Definition | Data Source | Green | Yellow | Red | Frequency |
|--------|-----------|-------------|-------|--------|-----|-----------|
| **Cash Balance** | Total cash in all business bank accounts at month-end | Bank statement (mBank/ING export) | Above reserve target for current stage (see Section 2.2) | 75-100% of reserve target | <75% of reserve target | Monthly |
| **Monthly Cash Burn / Surplus** | Total cash outflows - total cash inflows for the month | Accounting records from external bookkeeper + bank statements | Positive (cash surplus) from Month 5+ | Negative but within 10,000 PLN of zero (Month 5+) | Negative by >10,000 PLN after Month 5 | Monthly |
| **Runway Remaining** | Cash balance / average monthly net burn rate (trailing 3-month average). Expressed in months. | Calculated: bank balance / avg monthly deficit (or surplus, in which case runway = "infinite") | >3 months | 1.5-3 months | <1.5 months | Monthly |
| **Accounts Receivable (B2B)** | Total outstanding invoices from school contracts not yet paid | Proassist invoicing or manual Google Sheet B2B tracker | <30 days average aging | 30-60 days average aging | >60 days average aging or any invoice >90 days | Monthly |

### 2.2 Cash Reserve Targets by Stage

| Stage | Minimum Cash Reserve | Rationale |
|-------|---------------------|-----------|
| Month 1-4 (Ramp) | 40,000 PLN | Covers 1.5 months of lean operating costs |
| Month 5-6 (Pre-Summer) | 60,000 PLN | Must accumulate buffer before July-August revenue dip |
| Month 7-8 (Summer) | Depleting toward 30,000 PLN floor | Expected drawdown; below 30K triggers emergency action |
| Month 9-14 (Growth) | Rebuilding to 80,000+ PLN | Strong revenue should rapidly rebuild |
| Month 15+ (Mature) | 100,000+ PLN (2 months costs) | Comfortable buffer for disruption |

### 2.3 Unit Economics Metrics

| Metric | Definition | Data Source | Green | Yellow | Red | Frequency |
|--------|-----------|-------------|-------|--------|-----|-----------|
| **Burn Rate** | Total monthly operating expenses (fixed + variable), excluding one-time investments | External accountant monthly report | Month 1-3: <30,000 PLN; Month 4-6: <43,000 PLN; Month 7-12: <53,000 PLN | Within 10% above target | >10% above target | Monthly |
| **Revenue per Therapist (Annual, Trailing 12-Month)** | Total therapy + diagnostic revenue in trailing 12 months / average therapist FTE count over same period | Proassist invoicing + headcount tracking | >200,000 PLN/therapist/year | 150,000-200,000 PLN | <150,000 PLN | Monthly (from Month 12) |
| **Cost per Session** | Total monthly operating costs / total sessions delivered in the month | Accounting data / Proassist session count | <120 PLN/session | 120-150 PLN/session | >150 PLN/session (losing money per session at standard pricing) | Monthly |
| **Blended Revenue per Session** | Total monthly revenue / total sessions delivered | Proassist invoicing / session count | >180 PLN | 160-180 PLN | <160 PLN (below target pricing) | Monthly |
| **Gross Margin per Session** | (Blended revenue per session - cost per session) / blended revenue per session x 100 | Calculated from above | >35% | 20-35% | <20% | Monthly |
| **Diagnostic Package Revenue** | Total revenue from diagnostic packages (ASD, ADHD) in the month | Proassist invoicing — filter by diagnostic service codes | Month 4-6: >5,000 PLN/month; Month 7+: >8,000 PLN/month | 50-100% of target | <50% of target | Monthly |
| **B2B Revenue** | Total revenue from school training, consultation retainers, and IPET services | B2B tracking Google Sheet + Proassist invoicing | Month 6-12: >3,000 PLN/month; Month 13+: >7,000 PLN/month | 50-100% of target | <50% of target | Monthly |

---

## 3. Client Health Metrics

### 3.1 Retention Cohort Analysis

Track each monthly intake cohort and measure what percentage remains active over time. This is the single most important indicator of whether the center is delivering value.

**Methodology**: Define a "cohort" as all clients who had their first therapy session in a given calendar month. A client is "active" if they attended at least 1 session in the trailing 30-day period. A client is "churned" if they have not attended a session in 45+ days and have not rescheduled.

| Metric | Definition | Data Source | Green | Yellow | Red | Frequency |
|--------|-----------|-------------|-------|--------|-----|-----------|
| **30-Day Retention** | % of cohort still active 30 days after first session | Proassist — compare first visit date to most recent visit date for each client | >90% | 80-90% | <80% | Monthly per cohort |
| **90-Day Retention** | % of cohort still active 90 days after first session | Same | >75% | 60-75% | <60% | Monthly per cohort |
| **180-Day Retention** | % of cohort still active 180 days after first session | Same | >65% | 50-65% | <50% | Monthly per cohort (from Month 7) |
| **Annual Retention** | % of cohort still active 12 months after first session | Same | >60% | 45-60% | <45% | Monthly per cohort (from Month 13) |

**Cohort tracking template (Google Sheet)**:

```
          Cohort: Jan   Feb   Mar   Apr   May   Jun   ...
Month 1:   100%  100%  100%  100%  100%  100%
Month 2:    92%   94%   91%   ...
Month 3:    85%   88%   ...
Month 4:    80%   ...
...
```

Each cell = (# active clients from that cohort in that month) / (# clients who started in the cohort month) x 100. Color-code using the thresholds above.

**Churn reason tracking**: When a client becomes inactive (no session in 45+ days), the care coordinator contacts them to understand why and logs the reason in the client record. Categorize as: completed therapy, financial, scheduling, dissatisfaction, therapist departure, relocation, or unknown.

### 3.2 Client Satisfaction Metrics

| Metric | Definition | Data Source | Green | Yellow | Red | Frequency |
|--------|-----------|-------------|-------|--------|-----|-----------|
| **Net Promoter Score (NPS)** | "On a scale of 0-10, how likely are you to recommend our center to another family?" NPS = % Promoters (9-10) - % Detractors (0-6) | Google Forms survey sent via WhatsApp link. First survey at Month 3; then quarterly. | >50 | 30-50 | <30 | Quarterly |
| **Post-Intake Satisfaction** | 3-question form after initial consultation: "Did you feel heard? Was the process clear? Would you return?" (Yes/No each) | Paper form at reception or Google Form link sent via SMS after visit | >90% "Yes" on all three | 75-90% | <75% on any question | Per intake (reviewed monthly) |
| **Coordination Perception Score** | "Do you feel the therapists working with your child are communicating with each other and working as a team?" (1-5 scale) | Added as question #3 on the quarterly NPS survey | Average >4.0 | 3.5-4.0 | <3.5 | Quarterly |
| **Parent Complaint Rate** | Number of formal complaints logged / number of active clients | Incident log (Google Sheet maintained by coordinator) | <2% of active clients/quarter | 2-5% | >5% | Quarterly |

### 3.3 Diagnostic & Conversion Metrics

| Metric | Definition | Data Source | Green | Yellow | Red | Frequency |
|--------|-----------|-------------|-------|--------|-----|-----------|
| **Diagnostic-to-Therapy Conversion Rate** | % of families who complete a diagnostic package and subsequently enroll in ongoing therapy at the center | Google Sheet funnel tracker: diagnostic client list, cross-referenced with therapy enrollment | >50% | 30-50% | <30% | Monthly (from Month 4) |
| **Diagnostic Throughput** | Number of complete diagnostic packages delivered per month | Proassist — count completed diagnostic service sequences | Month 4-6: 3-5/month; Month 7-12: 5-8/month; Month 13+: 8-10/month | Within 50% of target | <50% of target | Monthly |
| **Diagnostic Turnaround Time** | Calendar days from diagnostic intake session to results delivery meeting | Manual tracking per diagnostic case in Google Sheet | <21 days | 21-30 days | >30 days | Per case (reviewed monthly) |

### 3.4 Engagement Metrics

| Metric | Definition | Data Source | Green | Yellow | Red | Frequency |
|--------|-----------|-------------|-------|--------|-----|-----------|
| **Session Attendance Rate** | (Sessions attended) / (Sessions scheduled, excluding client-initiated cancellations with >24h notice) x 100 | Proassist scheduling | >90% | 85-90% | <85% | Monthly |
| **No-Show Rate** | (Sessions where client did not appear and did not cancel) / (Total scheduled sessions) x 100 | Proassist scheduling | <5% | 5-10% | >10% | Monthly |
| **Average Sessions per Client per Month** | Total sessions delivered / active client count | Proassist data | >4 (implies multi-modal or 2x/week) | 3-4 | <3 (clients may be under-utilizing) | Monthly |

---

## 4. Coordination Quality Metrics

These metrics answer the question: **Is the coordination value proposition actually being delivered, or is it just marketing?**

This is the hardest category to measure because coordination is a process, not an event. The metrics below are proxies — imperfect but actionable.

| # | Metric | Definition | Data Source | Green | Yellow | Red | Frequency |
|---|--------|-----------|-------------|-------|--------|-----|-----------|
| 1 | **Case Conference Completion Rate** | % of multi-service clients who had their scheduled monthly case conference actually conducted in the calendar month | Google Sheet case conference log: list all multi-service clients, check box when conference completed | >90% | 75-90% | <75% (coordination is breaking down) | Monthly |
| 2 | **Treatment Plan Currency** | % of active clients whose treatment plan has been reviewed and updated within the last 90 days | Google Drive — check "Last updated" date on each treatment plan document. Care coordinator audits monthly. | >95% | 85-95% | <85% (treatment plans are becoming stale) | Monthly |
| 3 | **Monthly Parent Progress Report Delivery** | % of active multi-service clients who received their monthly written progress update by the 5th of the following month | Care coordinator tracks delivery in Google Sheet (sent date column) | >90% sent on time | 75-90% | <75% (parents are not seeing coordination) | Monthly |
| 4 | **Cross-Therapist Note Access Rate** | For shared clients: % of therapists who accessed the other therapist's most recent session notes (in Proassist) at least once in the past week | Proassist access logs (if available) OR self-reported by therapists in weekly team meeting | >80% of shared-client therapist pairs | 60-80% | <60% (therapists are working in silos) | Weekly (reviewed monthly) |
| 5 | **Parent Coordination Perception** | "Do you feel the therapists working with your child communicate with each other?" (1-5 scale, from quarterly survey) | Quarterly NPS survey (question #3) | Average >4.0 | 3.5-4.0 | <3.5 (parents do not perceive coordination) | Quarterly |
| 6 | **Coordination Note Presence** | % of monthly parent progress reports that contain a specific "Coordination Note" connecting observations across modalities (not just individual therapist updates pasted together) | Care coordinator self-audits a random sample of 10 reports/month; checks for the presence of a genuine cross-modality observation | >80% contain genuine coordination insight | 60-80% | <60% (reports are fragmented, not coordinated) | Monthly |
| 7 | **Weekly Team Meeting Attendance** | % of clinical staff who attended the Monday weekly flagged-case meeting | Meeting attendance log (coordinator records) | >90% | 75-90% | <75% | Weekly (reviewed monthly) |
| 8 | **Treatment Plan Goal Alignment** | At quarterly review, % of multi-service clients where all assigned therapists agree that the treatment plan goals are still appropriate and coordinated | Recorded during quarterly progress review meeting. Coordinator notes any disagreements or misalignments. | >90% aligned | 75-90% | <75% (therapists are working toward different goals) | Quarterly |

---

## 5. Leading vs. Lagging Indicators

### 5.1 Classification Matrix

| Indicator | Type | What It Predicts | Lead Time | Action If Deteriorating |
|-----------|------|-----------------|-----------|------------------------|
| **Weekly inquiry volume** | LEADING | Future client count and revenue (6-8 weeks ahead) | 6-8 weeks | If <50% of target for 2 consecutive weeks: increase marketing spend, activate referral program, contact pediatricians and schools |
| **Inquiry-to-consultation conversion** | LEADING | Whether the intake funnel is working | 2-4 weeks | If <40%: review phone screening script, check response time (is coordinator calling back within 2 hours?), mystery-shop own intake process |
| **No-show rate (weekly)** | LEADING | Client disengagement before formal churn | 4-8 weeks | If >10% for 2 weeks: coordinator calls each no-show client within 24 hours; review whether scheduling is convenient; check if specific therapist's clients are no-showing more |
| **Session notes completion rate** | LEADING | Coordination quality and documentation compliance | 2-4 weeks | If <90%: direct conversation with non-compliant therapists; identify barriers (time, system, motivation); this predicts case conference quality and parent communication quality |
| **Waitlist size** | LEADING | Revenue ceiling and capacity constraints | 4-12 weeks | If growing: begin recruiting next therapist. If shrinking to zero: demand problem — investigate |
| **Cash balance vs. reserve target** | LEADING | Financial crisis (especially pre-summer) | 4-8 weeks | If trending below target: reduce discretionary spending, defer non-essential hires, accelerate B2B invoicing |
| **Therapist satisfaction (informal)** | LEADING | Therapist departure (the #1 operational risk) | 2-6 months | Founder checks in 1:1 monthly; if any therapist expresses dissatisfaction, address immediately — departure notice follows 2-6 months later |
| **Monthly Billable Sessions (MBS)** | LAGGING | Overall operational health (confirms past performance) | 0 (retrospective) | Primary revenue driver; decompose into utilization x therapists x working days to find root cause |
| **NPS** | LAGGING | Client satisfaction and referral propensity | 0 (retrospective, quarterly) | Trend matters more than any single score; declining NPS predicts future retention and referral problems |
| **Revenue per therapist** | LAGGING | Operational efficiency | 0 (retrospective) | Declining trend means either pricing pressure, utilization drop, or session mix shift |
| **Retention cohort curves** | LAGGING | Long-term business viability | 0 (retrospective, 3-6 month delay) | Steepening drop-off curves signal quality or satisfaction problems that occurred months ago |
| **Organic referral rate** | LAGGING | Product-market fit | 0 (retrospective) | The ultimate validation metric — but it confirms or denies PMF after the fact |

### 5.2 The Leading Indicator Stack

Monitor these five metrics weekly. Together, they provide 4-8 weeks of forward visibility into revenue, client health, and operational quality:

1. **Weekly inquiry volume** — Is demand healthy?
2. **Weekly no-show rate** — Are current clients engaged?
3. **Session notes completion** — Is the team maintaining quality discipline?
4. **Cash balance trajectory** — Is the business financially safe?
5. **Waitlist size** — Is capacity matching demand?

If all five are green, the lagging indicators will follow. If any turns yellow, investigate immediately — do not wait for the monthly review.

---

## 6. Anomaly Detection: Early Warning Signals

These five signals indicate something is going wrong before it shows up in standard KPIs. Each has a specific detection method and response protocol.

### Signal 1: Sudden Drop in Weekly Inquiries

| Attribute | Specification |
|-----------|--------------|
| **Detection** | Weekly inquiry count drops >40% from the trailing 4-week average, without a seasonal explanation (summer/holiday) |
| **Data Source** | Google Sheet inquiry log |
| **What it may indicate** | Google Ads account issue (spending paused, ad disapproved), negative online review gaining traction, competitor opened nearby, website down, or phone system not working |
| **Response protocol** | Within 24 hours: (1) Check Google Ads status, (2) Check Google My Business for new negative reviews, (3) Verify website and phone are functioning, (4) Check local competitor activity. If no technical cause found, increase marketing spend by 50% for 2 weeks and activate dormant referral channels. |
| **Escalation** | If inquiry volume does not recover within 3 weeks, founder conducts a full demand diagnostic: parent interviews, competitor pricing check, location reassessment. |

### Signal 2: Cluster of No-Shows from One Therapist's Clients

| Attribute | Specification |
|-----------|--------------|
| **Detection** | A single therapist has 3+ no-shows in a week (when their baseline is 0-1), or their no-show rate exceeds 15% in any 2-week period |
| **Data Source** | Proassist scheduling, filtered by therapist |
| **What it may indicate** | Client dissatisfaction with that specific therapist (detected before formal complaints), therapist behavior change (burnout, disengagement), or a scheduling problem affecting that therapist's slots |
| **Response protocol** | (1) Coordinator contacts each no-show client within 24 hours — probe gently ("Is the scheduling still working for you? Is there anything we can adjust?"). (2) Founder has a private 1:1 with the therapist — check for burnout, personal issues, or client conflicts. (3) Review the therapist's recent session notes for quality decline. |
| **Escalation** | If pattern continues for 2+ weeks, Clinical Director observes a session and reviews client feedback. Consider caseload redistribution. |

### Signal 3: Cash Reserve Trajectory Below Pre-Summer Target

| Attribute | Specification |
|-----------|--------------|
| **Detection** | By the end of April (if January launch) or 2 months before the first summer: cash reserves are tracking below 60,000 PLN based on current trajectory |
| **Data Source** | Bank balance + projected income/expenses for next 2 months (simple extrapolation in Google Sheet) |
| **What it may indicate** | Revenue ramp is slower than the base case; costs are higher than planned; the first summer will create a cash crisis |
| **Response protocol** | (1) Freeze all discretionary spending (no new equipment, no conferences, no team lunches). (2) Defer any planned hires by 2 months. (3) Reduce founder salary to minimum (3,000 PLN). (4) Accelerate B2B invoicing and follow up on outstanding receivables. (5) If reserve is projected to fall below 30,000 PLN during summer: activate BGK credit line application immediately or arrange personal bridge loan. |
| **Escalation** | If cash drops below 20,000 PLN at any point, this is a survival crisis. Consider reducing therapist hours (80% schedule), negotiating rent deferral with landlord, or emergency fundraising through the foundation entity. |

### Signal 4: Two or More Therapists Express Dissatisfaction in Same Quarter

| Attribute | Specification |
|-----------|--------------|
| **Detection** | Two or more therapists raise concerns about workload, compensation, management, or working conditions in 1:1 meetings, team meetings, or informal conversations within the same 3-month period |
| **Data Source** | Founder's 1:1 meeting notes; coordinator observation; therapist satisfaction survey (quarterly) |
| **What it may indicate** | A systemic culture or compensation problem that could lead to multiple departures. Losing 2 therapists simultaneously would be an existential threat to a 3-5 therapist center. |
| **Response protocol** | (1) Founder conducts individual deep-dive conversations within 1 week. (2) Identify common themes (compensation? workload? respect? career path? specific incident?). (3) Develop a concrete response plan addressing the root cause within 2 weeks. (4) If compensation is the issue: benchmark against market immediately and adjust if below 50th percentile. (5) Activate warm recruiting list as a precaution — not to replace, but to have backup ready. |
| **Escalation** | If a therapist gives formal notice within 2 weeks of this signal: immediately trigger the handover protocol AND prioritize retention of remaining staff with emergency measures (bonus, schedule flexibility, direct conversation about their concerns). |

### Signal 5: Declining Coordination Perception Score with Stable Other Metrics

| Attribute | Specification |
|-----------|--------------|
| **Detection** | The quarterly "Coordination Perception Score" (from parent survey) drops below 3.5 or declines by >0.5 points from the previous quarter, even while NPS and retention remain stable |
| **Data Source** | Quarterly NPS survey, question #3 |
| **What it may indicate** | Coordination processes are degrading even though individual therapy quality is maintained. This is the "we're a collection of therapists who happen to share a building" failure mode. Case conferences may be happening on paper but not producing real cross-modality alignment. Treatment plans may be stale. Monthly parent reports may lack genuine coordination content. |
| **Response protocol** | (1) Founder audits 5 randomly selected treatment plans for genuine cross-modality content. (2) Founder sits in on 3 case conferences as observer — are they real discussions or check-the-box exercises? (3) Coordinator audits 10 parent progress reports — do they contain specific coordination observations? (4) Based on findings, re-train the team on the coordination model with specific examples of what good coordination looks like vs. what "going through the motions" looks like. |
| **Escalation** | If the score does not recover in the following quarter, the center's core value proposition is failing. Founder must dedicate 2 full days to redesigning the coordination workflow — possibly simplifying it (fewer templates, more direct therapist-to-therapist conversation time) or strengthening it (mandatory joint observation sessions, paired therapy experiments). |

---

## 7. Data Collection Plan

For every metric category, this section specifies exactly where data comes from, who is responsible for collecting it, and the tools required.

### 7.1 Data Sources Overview

| Data Source | What It Provides | Access Method | Responsible Person |
|------------|-----------------|---------------|-------------------|
| **Proassist** | Session scheduling, attendance, no-shows, session notes, patient demographics, invoicing, revenue | Cloud dashboard + export to CSV/Excel | Admin (daily data), Coordinator (weekly review), Founder (monthly review) |
| **Google Sheets — Master Dashboard** | Calculated KPIs, trend charts, conditional formatting alerts, cohort analysis | Shared Google Sheet with multiple tabs | Coordinator (primary maintainer), Founder (reviewer) |
| **Google Sheets — Inquiry Log** | First contact tracking, referral source, conversion status | Manual entry by admin/coordinator at each inquiry | Admin/Coordinator |
| **Google Sheets — B2B Tracker** | School partnership pipeline, contract values, invoice status, referral attribution | Manual entry by founder/coordinator | Founder (pipeline), Admin (invoicing) |
| **Google Sheets — Case Conference Log** | Conference completion tracking, attendee log, action items | Coordinator enters after each conference | Coordinator |
| **Google Drive — Client Folders** | Treatment plan currency (via "last modified" date), case conference notes, progress tracking sheets | Care coordinator audits folder metadata monthly | Coordinator |
| **Google Forms — NPS Survey** | NPS score, coordination perception score, open-ended feedback | Sent via WhatsApp link quarterly; responses auto-populate a Google Sheet | Coordinator sends; Founder reviews responses |
| **Google Forms — Post-Intake Survey** | Initial consultation satisfaction | Paper form or digital link sent after first visit | Admin distributes; Coordinator reviews |
| **Bank Statements** | Cash balance, inflows, outflows | Monthly bank export (mBank/ING online banking) | Founder + External accountant |
| **External Accountant** | Verified monthly P&L, cost categorization, tax obligations | Monthly report delivered by accountant | External accountant (delivers); Founder (reviews) |
| **WhatsApp Business** | Parent communication records (not systematically tracked, but referenced for qualitative context) | WhatsApp app on coordinator's phone | Coordinator |

### 7.2 Data Collection Schedule

| Frequency | Task | Who | Time Required | Tool |
|-----------|------|-----|---------------|------|
| **Daily** | Mark no-shows in Proassist. Check session notes completion. Log any new inquiries. | Admin | 15-20 min (end of day) | Proassist + Inquiry Log Sheet |
| **Weekly (Monday AM)** | Calculate weekly utilization. Update inquiry log status. Count waitlist. Update leading indicator dashboard. Review no-show patterns by therapist. | Coordinator | 45-60 min | Google Sheet Dashboard |
| **Monthly (1st-3rd of month)** | Export Proassist data for prior month (sessions, revenue, client activity). Update monthly KPIs in dashboard. Calculate retention cohorts. Audit treatment plan currency (check "last modified" dates). Audit case conference completion. Calculate financial metrics (with bank statement). Review and update this document's targets if phase has changed. | Coordinator + Founder | 3-4 hours total (coordinator: 2-3h; founder: 1h review) | Google Sheet + Proassist + Bank |
| **Quarterly (within first week)** | Send NPS + coordination perception survey. Compile quarterly results. Run retention cohort analysis (30/60/90-day). Review churn reasons. Prepare quarterly summary for founder. | Coordinator | 4-5 hours | Google Forms + Google Sheet |
| **Annually** | Full metric review. Recalibrate all green/yellow/red thresholds based on actual performance and growth stage. Archive prior year data. Set targets for the coming year. | Founder + Coordinator | 1 full day | All sources |

### 7.3 Metric-by-Metric Data Source Map

| Metric | Primary Source | Secondary Source | Collector | Calculation |
|--------|---------------|-----------------|-----------|-------------|
| Sessions Completed Today | Proassist schedule (completed status) | — | Admin | Count of completed sessions |
| No-Show Count | Proassist schedule (no-show tag) | — | Admin | Count of no-show tags |
| Session Notes Completion | Proassist EDM (note exists = yes/no) | — | Coordinator | Sessions with notes / sessions completed x 100 |
| Weekly Utilization | Proassist schedule | — | Coordinator | Completed sessions / (therapists x days x 6 slots) x 100 |
| New Inquiries | Google Sheet Inquiry Log | — | Admin/Coordinator | Count of new rows per week |
| Inquiry-to-Consult Conversion | Google Sheet Inquiry Log (status column) | — | Coordinator | Scheduled consultations / inquiries (2-week trailing) x 100 |
| Waitlist Size | Google Sheet or Proassist waitlist | — | Coordinator | Count of families waiting |
| MBS | Proassist schedule export (monthly) | — | Admin | Count of completed + billable sessions |
| Active Client Count | Proassist (last visit date filter) | — | Coordinator | Unique clients with visit in trailing 30 days |
| Revenue per Therapist | Proassist invoicing / headcount | External accountant (verification) | Founder | Total therapy revenue / therapist FTE |
| Cancellation Rate | Proassist schedule | — | Admin | (No-shows + late cancellations) / scheduled x 100 |
| Organic Referral Rate | Google Sheet Inquiry Log (source column) | — | Coordinator | Referral-source clients / total new clients x 100 |
| Cash Balance | Bank statement | — | Founder | Direct reading |
| Burn Rate | External accountant monthly report | Bank statement (cross-check) | Founder | Total operating expenses |
| Runway | Calculated (cash / avg burn) | — | Founder | Cash balance / trailing 3-month avg net burn |
| Cost per Session | Accountant report / Proassist sessions | — | Founder | Total monthly costs / sessions delivered |
| Retention Cohorts | Proassist (first visit date + last visit date) | — | Coordinator | Cohort members active at 30/60/90/180 days / cohort size x 100 |
| NPS | Google Forms quarterly survey | — | Coordinator | % Promoters (9-10) - % Detractors (0-6) |
| Coordination Perception | Google Forms quarterly survey (Q3) | — | Coordinator | Average of 1-5 scale responses |
| Case Conference Completion | Google Sheet conference log | Google Drive conference notes (cross-check) | Coordinator | Conferences held / conferences scheduled x 100 |
| Treatment Plan Currency | Google Drive "last modified" metadata | — | Coordinator | Plans updated in last 90 days / total active plans x 100 |
| Cross-Therapist Note Access | Proassist access logs or self-report | — | Coordinator | Therapists who accessed shared notes / total shared-client pairs x 100 |
| Diagnostic Conversion | Google Sheet funnel tracker | Proassist enrollment records | Coordinator | Diagnostic clients enrolled in therapy / total diagnostic clients x 100 |

### 7.4 Dashboard Architecture

The master Google Sheet has the following tabs:

```
Tab 1: DAILY VIEW
  - Today's sessions completed vs. scheduled
  - No-shows today
  - Session notes completion %
  - (Auto-populated from daily data entry)

Tab 2: WEEKLY VIEW
  - Weekly utilization (chart: 12-week trend)
  - Weekly inquiries (chart: 12-week trend)
  - Inquiry conversion rate
  - Waitlist count
  - No-show rate by therapist
  - Leading indicator summary (5 lights: green/yellow/red)

Tab 3: MONTHLY VIEW
  - MBS (chart: 12-month trend)
  - Active client count (chart: 12-month trend)
  - Revenue per therapist
  - Cancellation rate
  - Organic referral rate
  - Cost per session
  - Cash balance vs. reserve target (chart)
  - Burn rate vs. revenue (chart)

Tab 4: RETENTION COHORTS
  - Cohort matrix (rows = cohort month, columns = months since start)
  - Color-coded cells (green/yellow/red)
  - Churn reason breakdown (pie chart)

Tab 5: COORDINATION QUALITY
  - Case conference completion rate (monthly trend)
  - Treatment plan currency (monthly trend)
  - Parent report delivery rate
  - Cross-therapist note access rate
  - Coordination perception score (quarterly)

Tab 6: FINANCIAL HEALTH
  - Cash balance (monthly trend)
  - Revenue vs. costs (monthly stacked chart)
  - Runway remaining (monthly)
  - B2B revenue (monthly)
  - Diagnostic revenue (monthly)
  - Revenue mix breakdown (quarterly pie chart)

Tab 7: INQUIRY LOG (raw data)
  - One row per inquiry
  - Columns: date, source, child age, service requested, status, consultation date, enrollment date, referral source

Tab 8: B2B TRACKER (raw data)
  - School pipeline stages
  - Contract values and dates
  - Invoice status and aging

Tab 9: EARLY WARNING LOG
  - Date, signal detected, description, response taken, outcome
  - Used to track anomaly detection actions and learn from patterns
```

---

## Appendix A: Metric Implementation Priority

Not all metrics should be tracked from Day 1. The center's monitoring capability should scale with operations.

### Day 1 (Must Have Before Opening)

- Sessions completed daily
- No-show count daily
- Session notes completion
- New client inquiry log
- Cash balance
- Weekly utilization

### Month 3 (Add When Team Stabilizes)

- Monthly Billable Sessions (MBS)
- Active client count
- Revenue per therapist
- Cancellation rate
- Organic referral rate
- Post-intake satisfaction survey
- 30-day retention cohort tracking

### Month 6 (Add When Coordination Model is Running)

- Case conference completion rate
- Treatment plan currency
- Parent progress report delivery rate
- Cross-therapist note access rate
- NPS + coordination perception survey (first quarterly survey)
- Cost per session
- Burn rate and runway
- B2B revenue tracking
- Diagnostic conversion funnel

### Month 9+ (Full Monitoring Suite)

- All metrics active
- 90-day and 180-day retention cohorts
- Anomaly detection signals monitored weekly
- Annual metric recalibration scheduled

### Ongoing Responsibility

| Role | Monitoring Responsibility | Time Commitment |
|------|--------------------------|-----------------|
| **Admin** | Daily data entry (Proassist tags, inquiry log). Weekly data export for coordinator. | 15-20 min/day |
| **Care Coordinator** | Weekly dashboard update. Monthly full metric review. Quarterly survey administration. Treatment plan and conference auditing. | 3-4 hours/week |
| **Founder / Clinical Director** | Monthly financial metric review. Quarterly strategic metric review. Annual target recalibration. Anomaly response decisions. | 2-3 hours/month (ongoing) + 1 day (annual) |
| **External Accountant** | Monthly verified P&L. Quarterly tax-related reconciliation. | Per engagement terms |

---

## Appendix B: Metric Recalibration Schedule

All green/yellow/red thresholds in this document are calibrated for the center's first 12 months. They must be recalibrated as the center matures.

| When | Recalibrate | Based On |
|------|-------------|----------|
| Month 6 | Utilization targets, inquiry targets, MBS targets | Actual ramp-up speed vs. plan |
| Month 12 | All thresholds | Full year of actual data; compare to base case projections |
| Annually thereafter | All thresholds | Prior year actuals + growth targets for the coming year |

The key principle: thresholds should be challenging but achievable. If a metric is perpetually green, the threshold is too easy and provides no signal. If a metric is perpetually red despite reasonable performance, the threshold is unrealistic and will be ignored.

---

*Monitoring Specifications produced by the Data Analyst. This document should be implemented in parallel with the technology stack setup (Proassist + Google Workspace) and reviewed against actual data quality starting Month 1. Metrics that prove uncollectable or irrelevant should be dropped without guilt — a smaller dashboard that gets used beats a comprehensive dashboard that gets ignored.*
