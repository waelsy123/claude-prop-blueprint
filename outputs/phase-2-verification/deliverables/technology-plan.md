# Technology Plan: Therapy & Diagnosis Center for Children with Special Needs

*Prepared by: Systems Architect*
*Phase: 2 — Verification & Planning*
*Date: February 2026*

---

## Executive Summary

This plan recommends a **buy-first, extend-later** technology strategy built around a Polish-language cloud-based practice management system as the backbone, supplemented by commodity tools (Google Workspace, WhatsApp Business) for communication and collaboration. Total technology cost: **3,200-5,500 PLN one-time setup + 550-750 PLN/month recurring** at Day 1, scaling to **800-1,200 PLN/month** by Year 1.

The central architectural decision is to use **Proassist** (proassist.pl) as the practice management platform — it is Polish-language, cloud-hosted, RODO-compliant, designed for medical/therapy practices, and priced for small clinics. Custom-built software is not justified at this scale and budget.

The coordination backbone — shared treatment plans, cross-therapist visibility, case conference notes — will be implemented through a combination of Proassist's patient records and a structured shared drive (Google Workspace), not through custom software. This is deliberately low-tech because the coordination value proposition depends on therapist behavior and process discipline, not on software sophistication.

---

## System Overview

### Component Diagram

```
┌─────────────────────────────────────────────────────────────────────┐
│                        PARENT-FACING LAYER                          │
│                                                                     │
│  ┌──────────────┐  ┌──────────────┐  ┌───────────────┐             │
│  │   Website     │  │  WhatsApp    │  │  SMS/Email    │             │
│  │  (booking +   │  │  Business    │  │  Reminders    │             │
│  │   info)       │  │  (comms)     │  │  (Proassist)  │             │
│  └──────┬───────┘  └──────┬───────┘  └───────┬───────┘             │
│         │                  │                   │                     │
└─────────┼──────────────────┼───────────────────┼────────────────────┘
          │                  │                   │
┌─────────┼──────────────────┼───────────────────┼────────────────────┐
│         ▼                  ▼                   ▼                     │
│  ┌─────────────────────────────────────────────────────────┐        │
│  │                    PROASSIST                              │        │
│  │              (Practice Management Core)                   │        │
│  │                                                           │        │
│  │  ┌──────────┐ ┌──────────┐ ┌──────────┐ ┌──────────┐   │        │
│  │  │Scheduling│ │ Patient  │ │ Invoicing│ │   SMS    │   │        │
│  │  │& Calendar│ │ Records  │ │& Payments│ │Reminders │   │        │
│  │  └──────────┘ └──────────┘ └──────────┘ └──────────┘   │        │
│  │  ┌──────────┐ ┌──────────┐ ┌──────────┐                │        │
│  │  │  Online  │ │  EDM     │ │  Wait    │                │        │
│  │  │ Booking  │ │  (docs)  │ │  List    │                │        │
│  │  └──────────┘ └──────────┘ └──────────┘                │        │
│  └─────────────────────────────────────────────────────────┘        │
│                                                                     │
│                    COORDINATION LAYER                                │
│                                                                     │
│  ┌──────────────────────────────────────────────────────────┐       │
│  │              GOOGLE WORKSPACE                             │       │
│  │                                                           │       │
│  │  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐   │       │
│  │  │ Shared Drive  │  │  Google      │  │  Google      │   │       │
│  │  │ (Treatment    │  │  Sheets      │  │  Meet        │   │       │
│  │  │  Plans, Case  │  │  (Metrics,   │  │  (Parent     │   │       │
│  │  │  Notes)       │  │  Tracking)   │  │  Consults)   │   │       │
│  │  └──────────────┘  └──────────────┘  └──────────────┘   │       │
│  └──────────────────────────────────────────────────────────┘       │
│                                                                     │
│                      INTERNAL OPS LAYER                             │
│                                                                     │
│  ┌──────────────┐  ┌──────────────┐  ┌───────────────────┐         │
│  │  Accounting   │  │  Banking     │  │  Insurance /      │         │
│  │  (external    │  │  (mBank /    │  │  HR (external     │         │
│  │   bookkeeper) │  │   ING)       │  │   provider)       │         │
│  └──────────────┘  └──────────────┘  └───────────────────┘         │
│                                                                     │
│                  OPERATIONAL CORE                                    │
└─────────────────────────────────────────────────────────────────────┘
```

### Narrative

The architecture has four layers:

1. **Parent-Facing Layer**: Website for discovery and online booking, WhatsApp Business for ongoing communication, and automated SMS/email reminders via Proassist. Parents interact with the center through channels they already use daily.

2. **Practice Management Core (Proassist)**: The single system of record for scheduling, patient data, session documentation, invoicing, and appointment reminders. All clinical and administrative staff use this daily.

3. **Coordination Layer (Google Workspace)**: Shared treatment plans, case conference notes, progress tracking templates, and internal communication live here. This layer enables the cross-therapist visibility that is the center's core differentiator.

4. **Internal Ops Layer**: External services for accounting, banking, and HR/insurance — standard for a small Polish business.

---

## 1. Build vs. Buy Analysis

### Component-by-Component Evaluation

| Component | Buy (Off-the-Shelf) | Build (Custom) | Recommendation |
|---|---|---|---|
| **Scheduling** | Proassist: multi-room, multi-therapist calendar with online booking, SMS reminders, waitlist. Polish UI. ~150-300 PLN/mo. | Custom scheduling app: 30,000-80,000 PLN development, 3-6 months, ongoing maintenance. | **Buy.** Scheduling is a solved problem. No competitive advantage in custom scheduling. |
| **Client Records / EDM** | Proassist: electronic medical documentation, RODO-compliant, voice-to-text entry, templates. | Custom EHR: 100,000+ PLN, regulatory compliance burden, 6-12 months. | **Buy.** EDM compliance alone makes build prohibitive. |
| **Parent Communication** | WhatsApp Business (free) + Proassist SMS (4 PLN/confirmation). | Custom parent portal: 40,000-100,000 PLN, 4-8 months. | **Buy.** Parents already use WhatsApp. A custom portal would go unused. |
| **Invoicing / Payments** | Proassist: integrated invoicing, online payments (PayU/Przelewy24). | Custom billing: 15,000-30,000 PLN. | **Buy.** Standard invoicing needs. |
| **Coordination (Treatment Plans)** | Google Workspace Shared Drive with structured templates. | Custom coordination platform: 50,000-150,000 PLN. | **Buy + Template.** Coordination is a process problem, not a software problem at this scale. |
| **Analytics / Metrics** | Google Sheets + Proassist built-in statistics. | Custom BI dashboard: 20,000-50,000 PLN. | **Buy.** 3 rooms and 5 therapists do not need a data warehouse. |
| **Website** | Proassist provides a basic responsive website with booking widget. Upgrade to WordPress or Webflow later. | Custom website: 5,000-15,000 PLN. | **Buy (Proassist basic) initially, upgrade to WordPress by Month 3-6.** |

### Polish-Language Practice Management Software — Evaluation

| Product | Polish UI | Key Strengths | Key Weaknesses | Pricing (est.) | Verdict |
|---|---|---|---|---|---|
| **Proassist** (proassist.pl) | Yes, native Polish | Designed for small clinics. Scheduling, EDM, invoicing, SMS, online booking, voice-to-text, RODO compliance. Phone receptionist service available. Over 1,700 features. Free website included. | Not specifically designed for therapy centers (medical-first). Per-calendar pricing not publicly listed. 12-month contract with 3-month notice. | ~150-300 PLN/mo for 3-5 calendars (estimated from calculator model) | **Recommended.** Best fit for budget, features, and Polish-language support. |
| **Medfile** (medfile.pl) | Yes, native Polish | Free tier (50 patients/mo). Physiotherapy-specific features (ICF codes, pain visualization). Integration with ZnanyLekarz. NFZ integration. | Free tier too limited for a growing center. Less feature-rich on coordination side. | Free tier → paid tiers per-user (pricing requires direct inquiry) | **Strong alternative.** Good if Proassist pricing proves too high. |
| **MyDr EDM** (pro.mydr.pl) | Yes, native Polish | Most recognized PMS in Poland. Owned by Docplanner/ZnanyLekarz — deep integration with patient discovery platform. EDM, e-prescriptions. | Primarily designed for medical doctors, not therapy centers. ZnanyLekarz integration is a strength but also a lock-in. | Per-account pricing (requires direct inquiry) | **Worth evaluating.** The ZnanyLekarz integration is valuable for patient discovery. |
| **Cliniko** (cliniko.com) | No (English only) | Strong allied health features globally. GDPR compliant. Clean UX. | **No Polish language.** USD pricing. Not designed for Polish EDM/NFZ. | $45-395 USD/mo (~180-1,600 PLN) | **Not recommended.** Language barrier is a dealbreaker for therapists and admin. |
| **SimplePractice** | No (English, recently added Spanish) | Popular for mental health/therapy in US. | **No Polish.** US-centric (insurance claims). No PLN pricing. | $49-99 USD/mo (~200-400 PLN) | **Not recommended.** Wrong market. |
| **e-Gabinet** (egabinet.pl) | Yes, native Polish | Polish cloud-based system. Scheduling, documentation. | Smaller feature set. Less established. | Requires inquiry | **Backup option.** |

### Recommendation

**Proassist** as the core platform, with a trial period evaluation against **Medfile** before signing the 12-month contract. The decision criteria:

1. Can Proassist's patient record templates be configured to capture therapy-specific data (session notes structured for SI therapy, speech therapy, psychology)?
2. Does the per-calendar pricing model work for the center's 3-5 therapist configuration?
3. How well does the online booking flow work for parents?

**Action item**: Before committing, request demos from both Proassist and Medfile. Test with the founder and one therapist for 14 days (both offer free trials).

---

## 2. Recommended Technology Stack

### Day 1 Stack (Before Opening)

| Component | Product | Purpose | Monthly Cost (PLN) | One-Time Cost (PLN) |
|---|---|---|---|---|
| Practice Management | Proassist | Scheduling, patient records, EDM, invoicing, SMS reminders, online booking | 200-300 | 0 (cloud, no setup fee) |
| Collaboration | Google Workspace Business Starter (3-5 users) | Email (@centername.pl), shared drive, docs, sheets, meet | 80-135 (27 PLN/user x 3-5) | 0 |
| Parent Communication | WhatsApp Business | Direct messaging with parents, appointment confirmation, debrief summaries | 0 (free) | 0 |
| Website | Proassist-provided responsive website | Online presence, booking widget, therapist profiles | 0 (included) | 0 |
| Hardware | 2 laptops (admin + founder) | Daily operations, documentation | 0 | 3,000-4,500 |
| Hardware | Printer/scanner | Consent forms, diagnostic reports | 0 | 300-500 |
| Internet | Business fiber (symmetric) | Reliable connectivity for cloud systems | 100-150 | 0-200 (installation) |
| **TOTAL** | | | **380-585** | **3,300-5,200** |

### Month 6 Stack (Growth Phase)

| Addition | Product | Purpose | Monthly Cost (PLN) |
|---|---|---|---|
| Website upgrade | WordPress on shared hosting | Professional website, SEO, blog, therapist profiles | 50-100 (hosting + domain) |
| Additional Proassist calendars | Proassist (2 more calendars) | Psychologist + psychiatrist scheduling | +100-150 |
| Video conferencing (parent consults) | Google Meet (already in Workspace) | Online parent consultations, teacher training | 0 |
| Additional laptop | For 3rd-4th therapist | Documentation during/after sessions | 0 monthly / 1,500-2,500 one-time |
| NPS / feedback | Google Forms | Client satisfaction tracking | 0 |
| **Additional monthly** | | | **+150-250** |

### Year 1+ Stack (Full Operations)

| Addition | Product | Purpose | Monthly Cost (PLN) |
|---|---|---|---|
| Additional Proassist calendars | Proassist (up to 5-6 calendars) | Full therapist team | +100-200 |
| CRM / B2B tracking | Google Sheets (structured) or HubSpot Free | School partnership pipeline, referral tracking | 0 |
| Online training platform | Google Meet + Google Drive (recorded sessions) | Parent workshops, teacher training B2B | 0 |
| Backup laptop | Spare device | Business continuity | 0 monthly / 1,500 one-time |
| **Total monthly (Year 1)** | | | **~800-1,200** |

### Cost Summary by Phase

| Phase | Monthly Technology Cost | One-Time Costs |
|---|---|---|
| Day 1 | 380-585 PLN | 3,300-5,200 PLN |
| Month 6 | 530-835 PLN | 1,500-2,500 PLN (laptop) |
| Year 1+ | 800-1,200 PLN | 1,500 PLN (spare laptop) |

This is well within the 500-800 PLN/month budget specified in Phase 1. Day 1 is at the lower end; Year 1 pushes slightly above but remains modest.

---

## 3. Data Architecture

### Data Categories and Storage

| Data Category | Classification | Storage Location | Access Level | Examples |
|---|---|---|---|---|
| **Patient demographics** | Sensitive (RODO Art. 9 — children's health data) | Proassist (encrypted, cloud) | All clinical staff + admin | Name, PESEL, parent contact, address, DOB |
| **Diagnostic reports** | Highly sensitive | Proassist (patient record) + Google Drive (backup) | Lead clinician, assigned therapists, admin (read-only) | ADOS-2 results, ADI-R, psychological opinions, psychiatric diagnoses |
| **Treatment plans** | Sensitive | Google Drive (shared folder per child) + summary in Proassist | All assigned therapists, care coordinator | Goals, modality plan, frequency, responsible therapist |
| **Session notes** | Sensitive | Proassist (EDM) | Authoring therapist, lead clinician, care coordinator | What happened in session, observations, homework assigned |
| **Case conference notes** | Sensitive | Google Drive (structured folder) | All therapists assigned to child, care coordinator | Cross-specialist observations, plan adjustments, action items |
| **Progress tracking** | Sensitive | Google Sheets (structured template per child) | Assigned therapists, care coordinator, parents (summary only) | Skill assessments, milestone tracking, regression flags |
| **Parent communication** | Operational | WhatsApp Business (transient), Proassist (appointment records) | Admin/coordinator, relevant therapist | Appointment confirmations, session debrief summaries |
| **Financial records** | Confidential (business) | Proassist (invoicing) + external accounting software | Admin, founder, bookkeeper | Invoices, payment records, revenue data |
| **B2B contracts** | Confidential (business) | Google Drive (business folder) | Founder, admin | School contracts, training agreements, referral tracking |
| **Marketing / analytics** | Operational | Google Sheets, Google Analytics | Founder, admin | Website traffic, referral sources, conversion data |

### Therapy Data Structure

Each child in the system has:

```
Child Record (Proassist)
├── Demographics (name, DOB, PESEL, parents, address)
├── Intake Form (concerns, history, kindergarten/school info)
├── Diagnostic Records
│   ├── Assessment sessions (dates, clinician, tools used)
│   ├── Diagnostic report (PDF, stored in record)
│   └── Formal diagnosis (ICD-10 code, issuing clinician)
├── Treatment Plan (link to Google Drive document)
│   ├── Active goals by modality (SI, speech, psychology)
│   ├── Session frequency and schedule
│   ├── Responsible therapists
│   └── Review date (quarterly)
├── Session Notes (per visit, in Proassist EDM)
│   ├── Date, therapist, duration
│   ├── Activities / exercises
│   ├── Observations
│   ├── Homework / parent instructions
│   └── Next session plan
└── Progress Summaries (quarterly, stored in record)
    ├── Goals assessed
    ├── Skills improved / regressed
    └── Plan adjustments recommended
```

```
Coordination Folder (Google Drive — per child)
├── Treatment Plan v[X] (Google Doc)
│   ├── Current goals by modality
│   ├── Cross-specialist alignment notes
│   └── Parent-visible summary
├── Case Conference Notes/
│   ├── YYYY-MM-DD Conference Notes.gdoc
│   └── (one per meeting)
├── Progress Tracking Sheet (Google Sheet)
│   ├── Tab per modality
│   ├── Skill assessment scores over time
│   └── Milestone log
└── Parent Communication Log/
    ├── Progress report sent YYYY-MM-DD
    └── (records of what was shared with parents)
```

### Cross-Therapist Data Sharing (Coordination Backbone)

This is the technology underpinning of the center's core value proposition. Implementation:

1. **Shared Treatment Plan (Google Doc)**: One document per child, owned by the care coordinator, editable by all assigned therapists. Structured with sections per modality. Each therapist updates their section weekly (5-minute commitment). The care coordinator reviews weekly and flags misalignments.

2. **Case Conference Notes (Google Doc)**: Created for each case conference (monthly per child, or ad-hoc). Template includes: attendees, each therapist's update, cross-specialist observations, agreed plan adjustments, action items with owners.

3. **Progress Tracking (Google Sheet)**: Standardized skill assessment scores entered monthly. Simple line charts auto-generate to show trends. The care coordinator uses this to prepare quarterly parent progress reports.

4. **Proassist Session Notes**: Each therapist records session-level notes in Proassist. Other therapists assigned to the same child can read these notes. This provides visit-level detail that complements the higher-level treatment plan.

**Why Google Workspace instead of a custom coordination platform**: At 3-5 therapists and 60-130 active clients, the coordination overhead is manageable with structured documents and clear process. A custom platform would cost 50,000-150,000 PLN to build, take 4-6 months, and introduce maintenance burden. The process discipline (weekly updates, monthly conferences) matters far more than the software. When the center scales beyond 8-10 therapists or opens a second location, this decision should be revisited.

### Data Retention and Deletion (RODO Compliance)

| Data Type | Retention Period | Legal Basis | Deletion Method |
|---|---|---|---|
| Patient health records (children) | 20 years from last visit (per Polish medical records law for minors) | Art. 6(1)(c) GDPR — legal obligation | Automated flag in Proassist; manual review before deletion |
| Diagnostic reports | 20 years from last visit | Art. 6(1)(c) GDPR | Same as above |
| Session notes | 20 years from last visit | Art. 6(1)(c) GDPR | Same as above |
| Treatment plans | 20 years from last visit | Art. 6(1)(c) GDPR | Same as above |
| Parent communication (WhatsApp) | 2 years after end of therapeutic relationship | Art. 6(1)(f) GDPR — legitimate interest | Manual deletion from device; archived summary in patient record |
| Financial records (invoices) | 5 years after fiscal year end (Polish tax law) | Art. 6(1)(c) GDPR | Proassist archival + accounting system retention |
| B2B contracts | Duration of contract + 3 years (statute of limitations) | Art. 6(1)(b) GDPR — contract performance | Manual deletion from Drive |
| Marketing data / website analytics | 26 months (Google Analytics default) | Art. 6(1)(a) GDPR — consent | Automatic expiry in GA4 |
| Consent forms (RODO) | Duration of processing + 5 years | Art. 6(1)(c) GDPR | Retained as proof of lawful processing |

**Note**: Polish medical records law (Ustawa o prawach pacjenta i Rzeczniku Praw Pacjenta) requires retention of medical documentation for 20 years from the end of the calendar year in which the last entry was made, with a special extension for minors — records must be kept at least until the patient turns 30 years old (whichever is longer). This is a critical compliance requirement.

---

## 4. Parent-Facing Technology

### Channel Evaluation

| Channel | Reach in Warsaw | Setup Cost | Ongoing Cost | Parents' Preference | Verdict |
|---|---|---|---|---|---|
| **WhatsApp Business** | Very high (~85-90% smartphone penetration in target demographic) | 0 PLN | 0 PLN | Preferred — already using daily. Low friction. | **Primary channel** |
| **SMS (via Proassist)** | Universal (100% reach) | 0 PLN (included in Proassist) | ~4 PLN/confirmation (optional) | Expected for reminders. Less suitable for conversations. | **Appointment reminders** |
| **Email** | High but low open rates for transactional messages | 0 PLN (Google Workspace) | 0 PLN | Acceptable for formal documents (reports, invoices). Not for urgent communication. | **Formal documents only** |
| **Dedicated Parent Portal / App** | Low initial adoption (requires download, login, learning) | 30,000-100,000 PLN (build) or 500-1,500 PLN/mo (SaaS) | 500-1,500 PLN/mo | Low willingness to adopt another app. Parents already have too many. | **Not recommended for Day 1. Revisit at Year 2.** |
| **Phone calls** | Universal | 0 PLN | ~100-200 PLN/mo (business line) | Expected for urgent matters and initial contact. High trust signal. | **For intake, urgent matters, and personal touch** |

### Recommended Parent Communication Architecture

**Day 1 — Month 6:**

1. **First contact**: Phone call or WhatsApp message to the center's number. Admin/coordinator responds within 2 hours during business hours.

2. **Appointment reminders**: Automated SMS via Proassist, 24 hours before appointment. Simple: "Reminder: Kacper's SI therapy session tomorrow at 15:00 at [Center Name]. If you need to reschedule, reply or call [number]."

3. **Session debriefs**: After each session, the therapist writes a 3-5 sentence summary in Proassist. The care coordinator sends a WhatsApp message to the parent with key points: what was worked on, what the therapist observed, any homework. This is the "moment of magic" — parents receive specific feedback about their child, not generic "it went well."

4. **Progress reports**: Quarterly. PDF generated from the Google Sheet progress tracking data, formatted as a 1-2 page summary with clear language. Sent via email (formal document) with a WhatsApp heads-up: "We've sent Kacper's quarterly progress report to your email. Would you like to schedule a call to discuss it?"

5. **Diagnostic reports**: Delivered in person during the results meeting. PDF copy sent via email afterward.

6. **General communication**: WhatsApp for scheduling changes, quick questions, logistical coordination. Phone for sensitive discussions (concerns, complaints, significant plan changes).

**Month 6+:**

7. **Online intake forms**: Google Forms (embedded on website) for pre-visit questionnaires. Parent fills out at home, data is manually entered into Proassist by admin. Not ideal, but avoids custom development.

8. **Online parent consultations**: Google Meet for scheduled video calls with care coordinator or therapist. Useful for working parents who cannot visit in person for progress reviews.

### What NOT to Build

A dedicated parent portal or mobile app is explicitly not recommended for Day 1 through Year 1. Reasoning:

- **Adoption barrier**: Parents are already using WhatsApp and email. Asking them to install and learn another app creates friction with no proportional benefit.
- **Cost**: A functional parent portal (login, appointment view, progress dashboard, messaging) would cost 40,000-100,000 PLN to build or 500-1,500 PLN/month for a SaaS solution. This exceeds the entire annual technology budget.
- **Maintenance burden**: A portal requires ongoing development, bug fixes, and support — resources this center does not have.
- **The real value is in the content, not the container**: A thoughtful WhatsApp message after each session builds more trust than a beautiful dashboard that shows generic progress bars.

**Trigger for revisiting this decision**: When the center exceeds 100 active families OR opens a second location, a parent portal becomes worth evaluating. Until then, WhatsApp + email + phone is sufficient and preferred by parents.

---

## 5. Coordination Technology

### The Core Challenge

The center's differentiator is coordination. This means any therapist working with a child must be able to:
1. See the child's current treatment plan and goals across all modalities
2. Read session notes from other therapists working with the same child
3. Know what other therapists are focusing on this week/month
4. Contribute to and access case conference records
5. Update progress against shared goals

### Implementation

#### Layer 1: Proassist (Visit-Level Data)

Each therapist records session notes in Proassist after every visit. Proassist's patient record system allows multiple practitioners to access the same patient's records. This gives basic cross-therapist visibility at the session level.

**What Proassist provides**: Who saw the child, when, what was done, what was observed.

**What Proassist does NOT provide**: A structured treatment plan with cross-modality goals, case conference summaries, or progress trend visualization.

#### Layer 2: Google Workspace (Coordination Data)

A structured Google Drive folder hierarchy fills the gap:

```
Shared Drive: [Center Name] Clinical
├── TEMPLATES/
│   ├── Treatment Plan Template.gdoc
│   ├── Case Conference Template.gdoc
│   ├── Progress Tracking Template.gsheet
│   ├── Parent Progress Report Template.gdoc
│   └── Intake Form Template.gdoc
├── ACTIVE CLIENTS/
│   ├── [Child Last Name, First Name] - [ID]/
│   │   ├── Treatment Plan - [Child Name].gdoc
│   │   ├── Progress Tracking - [Child Name].gsheet
│   │   ├── Case Conferences/
│   │   │   ├── 2026-01-15 Conference Notes.gdoc
│   │   │   └── 2026-02-12 Conference Notes.gdoc
│   │   ├── Diagnostic Reports/
│   │   │   └── [uploaded PDFs]
│   │   └── Parent Reports/
│   │       └── 2026-Q1 Progress Report.pdf
│   └── [Next Child]/
│       └── ...
├── ARCHIVED CLIENTS/
│   └── [same structure, moved here on discharge]
├── B2B PARTNERSHIPS/
│   └── [School Name]/
│       ├── Contract.pdf
│       ├── Training Materials/
│       └── Referral Log.gsheet
└── OPERATIONS/
    ├── Weekly Team Meeting Notes/
    ├── Center Metrics Dashboard.gsheet
    └── Process SOPs/
```

#### Layer 3: Process (The Actual Coordination)

Technology enables but does not create coordination. The operational processes that make coordination real:

| Process | Frequency | Who | Technology Used | Time Required |
|---|---|---|---|---|
| Session note entry | After every session | Each therapist | Proassist (voice-to-text or typing) | 5-10 min |
| Treatment plan update | Weekly | Each therapist (their section) | Google Doc | 5 min |
| Case conference | Monthly per child (or ad-hoc) | All assigned therapists + coordinator | In-person meeting; notes in Google Doc | 15-20 min per child |
| Progress assessment | Monthly | Each therapist (their modality) | Google Sheet | 10 min |
| Parent progress report | Quarterly | Care coordinator (compiles from all therapists) | Google Doc template + Google Sheet data | 30-45 min per child |
| Cross-therapist note review | Weekly | Each therapist (reads other therapists' notes) | Proassist patient record | 5-10 min per shared child |

**Total coordination overhead per therapist**: ~2-3 hours/week for a caseload of 15-20 children with 5-8 shared across therapists. This is the cost of the coordination value proposition. It must be budgeted as non-billable time.

### Why This Works at Scale (3-8 Therapists)

At 3-8 therapists and 60-130 active clients, the coordination overhead is:
- ~60-130 treatment plan documents (one per child)
- ~30-65 shared children (requiring cross-therapist coordination)
- ~30-65 case conferences per month (15-20 min each)
- ~60-130 progress tracking sheets

This is manageable with Google Workspace and a disciplined care coordinator. The care coordinator is the human integration layer — they ensure treatment plans are updated, conferences happen, and parent reports go out.

### When This Breaks (Scaling Trigger)

This approach will strain at:
- **10+ therapists**: Folder navigation becomes unwieldy; need dedicated software
- **150+ active clients**: Care coordinator becomes a bottleneck; need a second coordinator or automation
- **2+ locations**: Shared Drive becomes insufficient for multi-site coordination; need a proper clinical management system

**Scaling technology**: When these triggers are hit (likely Year 2-3), evaluate purpose-built clinical coordination platforms or commission custom development. By then, the center will have revenue to fund it and, critically, will know exactly what features matter based on 12-18 months of operational experience. Building custom software before understanding the real workflow is a common and expensive mistake.

---

## 6. Architecture Decision Records

### ADR-001: Practice Management Platform — Buy Off-the-Shelf (Proassist)

**Context**: The center needs scheduling, patient records, invoicing, appointment reminders, and online booking. These functions are the operational backbone. The team (therapists + admin) will use this system daily, in Polish.

**Options Considered**:

1. **Custom-built system**: Build a bespoke practice management application tailored to therapy centers.
   - Pros: Perfectly tailored; no vendor dependency; could include coordination features natively.
   - Cons: 80,000-200,000 PLN development cost; 4-8 months to build; ongoing maintenance (5,000-10,000 PLN/month); requires technical founder or CTO; massive distraction from opening a therapy center.

2. **International SaaS (Cliniko, SimplePractice)**: Use an established English-language platform.
   - Pros: Mature products; good UX; proven at scale.
   - Cons: No Polish language interface — therapists and admin work in Polish daily. No PLN invoicing natively. No Polish EDM compliance. USD pricing adds FX risk.

3. **Polish practice management SaaS (Proassist, Medfile, MyDr EDM)**: Use a Polish-language cloud platform designed for Polish medical practices.
   - Pros: Polish UI; RODO compliant; PLN pricing; EDM support; SMS integration with Polish providers; designed for Polish medical/therapy workflow.
   - Cons: Not specifically designed for pediatric therapy coordination (medical-first design); less polished UX than international competitors; vendor lock-in via 12-month contract.

**Decision**: Option 3 — **Proassist** as the primary platform, with Medfile as the backup choice.

**Rationale**:
- Polish language is non-negotiable. Therapists will not adopt a system they cannot read fluently under time pressure between sessions.
- RODO compliance and Polish EDM are legal requirements, not nice-to-haves.
- Budget constraint (500-800 PLN/month total technology) eliminates custom development entirely.
- Proassist's feature set (scheduling, EDM, invoicing, SMS, online booking, voice-to-text, waitlist) covers 80% of operational needs out of the box.
- The remaining 20% (coordination features) are addressed by Google Workspace at near-zero marginal cost.

**Consequences**:
- Gains: Fast deployment (days, not months); no development risk; professional EDM compliance; RODO infrastructure included; ongoing support during business hours.
- Gives up: Custom coordination features; therapy-specific data models; perfect workflow fit.
- Risks accepted: Vendor dependency on Proassist; 12-month contract; if Proassist raises prices or degrades, migration is disruptive but feasible (data export + reimport).

**Reversibility**: **Medium.** Patient data can be exported. Switching to another PMS (Medfile, MyDr) requires 2-4 weeks of migration and staff retraining. Switching to custom-built is harder (3-6 months). The 12-month contract is the binding constraint.

---

### ADR-002: Parent Communication Channel — WhatsApp Business + SMS

**Context**: Parents need to receive appointment reminders, session debrief summaries, progress updates, and have a channel for quick questions and scheduling changes. The channel must be adopted by parents with minimal friction.

**Options Considered**:

1. **Dedicated parent portal / mobile app**: Custom or SaaS-based portal with login, appointment view, messaging, and progress dashboard.
   - Pros: Professional; scalable; structured data capture; branded experience.
   - Cons: 40,000-100,000 PLN to build (or 500-1,500 PLN/month SaaS); parents must install and learn a new tool; adoption rates for healthcare portals among parents of young children are typically 20-40%; competes with apps parents already use.

2. **WhatsApp Business + SMS (Proassist) + email**: Use channels parents already have on their phones.
   - Pros: Zero adoption barrier (parents already use WhatsApp daily); free; instant delivery; personal feel; SMS is universal for reminders; email works for formal documents.
   - Cons: Less structured than a portal; WhatsApp messages are not automatically linked to patient records; risk of blurring personal and professional boundaries; limited reporting/analytics.

3. **Email-only**: All communication via email.
   - Pros: Professional; documented; searchable; free.
   - Cons: Low open rates for routine messages (~20-30%); slow for urgent communication; impersonal; parents in this demographic check WhatsApp 10x more often than email.

**Decision**: Option 2 — **WhatsApp Business + Proassist SMS + email for formal documents.**

**Rationale**:
- **Warsaw parents in the 30-45 age bracket use WhatsApp as their primary messaging tool.** Asking them to install another app to communicate with their child's therapy center is a friction the center cannot afford during the trust-building phase.
- Session debrief messages — the "moment of magic" where parents learn what happened in therapy — must arrive via a channel parents check within minutes, not hours. WhatsApp achieves this; email and portals do not.
- SMS via Proassist handles appointment reminders universally (works even for parents without smartphones).
- Email is reserved for formal documents: diagnostic reports, quarterly progress summaries, invoices.
- The cost difference is dramatic: 0 PLN/month (WhatsApp + email) vs. 500-1,500 PLN/month (portal SaaS) or 40,000+ PLN one-time (custom portal).

**Consequences**:
- Gains: Immediate adoption; zero cost; personal communication feel that builds trust; parents can share messages with partners easily.
- Gives up: Structured data in parent communication; analytics on parent engagement; branded experience; scalability beyond ~150 families.
- Risks accepted: WhatsApp messages not automatically archived in patient record (care coordinator must manually log key communications); risk of after-hours parent messages creating boundary issues (mitigated by WhatsApp Business auto-reply outside hours).

**Reversibility**: **Easy.** WhatsApp can be supplemented or replaced by a portal at any time. The communication content (debrief templates, progress report format) transfers directly to any future channel. No lock-in.

---

### ADR-003: Data Storage — Cloud (EU-Hosted) for Children's Health Data

**Context**: The center will store highly sensitive data: children's developmental diagnoses, therapy session records, behavioral observations, psychiatric assessments. This data is classified as "special category" under RODO/GDPR Article 9 (health data concerning minors). The storage decision must satisfy legal requirements and parent trust expectations.

**Options Considered**:

1. **On-premise server**: Physical server at the center, managed in-house or by a local IT provider.
   - Pros: Full physical control over data; no third-party data processor; perceived as "more secure" by some.
   - Cons: 5,000-15,000 PLN hardware + setup; requires IT expertise to maintain; backup complexity; single point of failure (fire, theft, hardware failure destroys data); physical security of the center may be insufficient; power/internet outages cause downtime.

2. **Cloud — EU-hosted SaaS (Proassist cloud, Google Workspace)**: Data stored in EU data centers by GDPR-compliant cloud providers.
   - Pros: No hardware to maintain; automatic backups; encryption at rest and in transit; data centers have physical security, redundancy, and disaster recovery that a 120m2 therapy center cannot match; GDPR/RODO compliant by design; accessible from any device.
   - Cons: Requires Data Processing Agreements (DPA) with cloud providers; data leaves the physical premises; dependent on provider's security practices; monthly subscription cost.

3. **Hybrid (cloud for scheduling/booking, on-premise for clinical records)**: Split sensitive clinical data to local storage while operational data is in the cloud.
   - Pros: Reduces exposure of most sensitive data to cloud; operational convenience for scheduling.
   - Cons: Complexity of managing two systems; synchronization challenges; the "sensitive" data still needs backup (which goes to cloud anyway); double the maintenance; therapists must switch between systems.

**Decision**: Option 2 — **Cloud, EU-hosted, via GDPR-compliant SaaS providers (Proassist + Google Workspace).**

**Rationale**:
- A 120m2 therapy center with 3-8 staff does not have the resources, expertise, or infrastructure to secure an on-premise server to the standard required for children's health data. A locked server closet is not physical security. Cloud providers (Google, Proassist's hosting) invest millions in security that this center cannot replicate.
- Proassist stores data in EU data centers and is RODO-compliant. Google Workspace data residency can be configured for EU.
- RODO does not prohibit cloud storage — it requires appropriate technical and organizational measures, lawful processing basis, and data processing agreements. All three are achievable with cloud SaaS.
- The hybrid approach adds operational complexity without meaningful security benefit — if the backup is in the cloud, the data is in the cloud anyway.

**Consequences**:
- Gains: Professional-grade security; automatic backups; disaster recovery; accessibility from any device; no hardware maintenance.
- Gives up: Physical control over data storage media; ability to operate during internet outages (mitigated by mobile hotspot backup).
- Risks accepted: Dependency on cloud providers' continued GDPR compliance; theoretical risk of cloud provider data breach (mitigated by encryption and DPA terms).

**Required actions**:
1. Execute Data Processing Agreement (DPA) with Proassist before entering patient data.
2. Configure Google Workspace data region to EU.
3. Enable 2-factor authentication on all accounts (Proassist + Google).
4. Document cloud storage decision in the center's RODO documentation.

**Reversibility**: **Medium.** Data can be exported from both Proassist and Google Workspace. Migration to on-premise or a different cloud provider would take 2-4 weeks. The DPA structure makes this a documented, reversible decision.

---

### ADR-004: Coordination Infrastructure — Structured Templates over Custom Software

**Context**: The center's core differentiator is coordination across therapists. The technology must enable shared treatment plans, case conference notes, progress tracking, and cross-therapist visibility. This is the most strategically important technology decision.

**Options Considered**:

1. **Custom coordination platform**: Build a web application specifically for therapy coordination — shared treatment plans, progress dashboards, case conference workflow, parent-facing progress views.
   - Pros: Perfectly tailored to the center's coordination model; could become a product (SaaS for other centers); impressive to investors and partners.
   - Cons: 50,000-150,000 PLN to build; 4-8 months development; requires product management expertise; ongoing maintenance; delays center opening if prioritized; builds software before understanding the real workflow.

2. **Off-the-shelf clinical collaboration platform**: Use existing platforms designed for multi-practitioner coordination (e.g., specialized EHR with care plan features).
   - Pros: Already built; potentially well-designed.
   - Cons: No Polish-language options exist at the therapy-center scale that include coordination features. International options (e.g., Athenahealth, Epic) are enterprise-scale and priced accordingly (10,000+ PLN/month). Massive overkill.

3. **Structured templates in Google Workspace**: Use Google Docs and Sheets with standardized templates for treatment plans, case conferences, and progress tracking, organized in a shared drive with clear folder structure.
   - Pros: Near-zero cost (included in Google Workspace); familiar tools (Docs, Sheets); deployable in days; flexible and adaptable as the team learns what works; no lock-in.
   - Cons: Not purpose-built; relies on human discipline to maintain structure; no automated workflows; limited reporting; will not scale elegantly beyond ~8-10 therapists.

**Decision**: Option 3 — **Structured Google Workspace templates** for Year 1, with explicit triggers for upgrading.

**Rationale**:
- The center does not yet know what "coordination" looks like operationally. The founder has a vision, but the actual workflows will emerge from practice. Building custom software before running the coordination process manually for 6-12 months would produce software that solves the wrong problems.
- Google Docs and Sheets are tools every therapist already knows how to use (or can learn in 30 minutes). Adoption friction is near zero.
- The cost difference is 0 PLN (Google Workspace) vs. 50,000-150,000 PLN (custom). The budget does not support custom development.
- If the coordination process works well on templates, the center has proven its value proposition without technology risk. If it fails, the failure is in the process, not the software — and that is a far cheaper lesson.
- At 3-5 therapists and 60-130 clients, the scale does not justify purpose-built software. The care coordinator is the integration layer.

**Consequences**:
- Gains: Fast deployment; zero development cost; flexibility to adapt templates as workflow evolves; no maintenance burden.
- Gives up: Automated workflows; polished parent-facing dashboards; analytics and reporting beyond manual Google Sheets.
- Risks accepted: Discipline-dependent (templates are useless if therapists don't fill them in); does not scale beyond ~10 therapists / 150 clients; looks less impressive than a custom platform (but "impressive" is not a requirement — "functional" is).

**Upgrade trigger**: When any of the following occur, commission a requirements document for custom coordination software:
- Center exceeds 8 therapists or 150 active clients
- Care coordinator spends >50% of time on document management rather than clinical coordination
- A second location is planned
- Parent feedback consistently requests digital progress visibility

**Reversibility**: **Easy.** Google Docs and Sheets data exports trivially. Templates and processes transfer to any future platform. No lock-in.

---

## 7. Security & Compliance

### RODO/GDPR Requirements for Children's Health Data

The center processes "special categories of personal data" under GDPR Article 9 — specifically, health data of minors. This triggers the highest tier of data protection obligations.

**Key Requirements**:

| Requirement | Implementation |
|---|---|
| **Lawful basis for processing** | Art. 9(2)(h) — health data processing for healthcare purposes. Art. 6(1)(b) — contractual necessity (therapy agreement with parents). Art. 6(1)(c) — legal obligation (medical documentation retention). |
| **Explicit consent for children's data** | Written consent from parent/legal guardian before any data collection. Consent form must specify: what data, why, how long, who processes it, rights of the data subject. Consent is freely withdrawable (but withdrawal does not affect lawfulness of prior processing). |
| **Data Protection Impact Assessment (DPIA)** | Required under Art. 35 GDPR because: (a) processing health data, (b) concerning vulnerable individuals (children), (c) systematic monitoring. Must be completed before operations begin. |
| **Records of processing activities** | Maintain a register per Art. 30 GDPR: categories of data, purposes, recipients, retention periods, security measures. |
| **Data Processing Agreements (DPA)** | Required with: Proassist (patient data processor), Google (Workspace data processor), any SMS provider, external bookkeeper. DPAs must specify processing scope, security measures, and breach notification. |
| **Data breach notification** | Notify UODO (Polish DPA) within 72 hours of discovering a breach involving personal data. Notify affected parents without undue delay if breach is high-risk. |
| **Right to access / erasure** | Parents can request a copy of all data held about their child. Erasure requests must be honored except where legal retention obligations apply (medical records: 20 years). |
| **Data minimization** | Collect only data necessary for therapy and administration. Do not collect data "just in case." |

### Access Control Matrix

| Role | Proassist Access | Google Drive Access | WhatsApp Access | Financial Data |
|---|---|---|---|---|
| **Founder / Clinical Director** | Full (all patients, all calendars, all reports) | Full (all folders) | Center WhatsApp Business account | Full |
| **Therapist (assigned)** | Own calendar + assigned patients' records | Assigned children's folders only | No direct parent WhatsApp (via coordinator) | None |
| **Therapist (not assigned)** | Own calendar only | No access to other children's folders | None | None |
| **Care Coordinator / Admin** | All calendars (scheduling), all patient demographics, limited clinical notes (as needed for coordination) | All active client folders (read + edit coordination docs) | Primary WhatsApp operator | Invoicing only |
| **Psychiatrist (B2B contractor)** | Own calendar + assigned patients' diagnostic records | Assigned children's diagnostic folders | None | None |
| **External Bookkeeper** | None | None | None | Invoicing data only (exported) |
| **Parents** | None (receive information via WhatsApp/email) | None | Receive messages from coordinator | Own invoices only |

### Backup and Disaster Recovery

| Component | Backup Method | Frequency | Recovery Time Objective (RTO) | Recovery Point Objective (RPO) |
|---|---|---|---|---|
| Proassist (patient data) | Automated cloud backup by Proassist | Continuous (cloud-native) | <4 hours (provider SLA) | <1 hour |
| Google Workspace (coordination docs) | Google's built-in redundancy + Google Vault (if enabled) | Continuous | <2 hours | Near-zero (real-time sync) |
| Local devices (laptops) | No critical data should reside only on local devices. All work in cloud. | N/A | Replace device, log into cloud | N/A |
| WhatsApp Business messages | Export chat history monthly to Google Drive (manual) | Monthly | N/A (not business-critical) | Up to 1 month |

**Key principle**: No critical data should exist only on a local device. All patient records live in Proassist (cloud). All coordination documents live in Google Drive. If a laptop is stolen or destroyed, the center logs into a new device and is operational within 1 hour.

### Physical Security Measures

Even with cloud storage, the center must secure physical access to devices:

1. All laptops: full-disk encryption enabled (BitLocker or FileVault), auto-lock after 5 minutes idle, strong passwords
2. No patient data on USB drives or printed and left accessible
3. Printer: positioned in staff-only area, print queue clears automatically
4. Wi-Fi: WPA3 encryption, separate guest network for parents in waiting area
5. Screen privacy: therapist screens not visible from waiting area or doorways

---

## 8. Cost Estimate

### Monthly Technology Costs by Growth Stage

| Component | Day 1 (PLN/mo) | Month 6 (PLN/mo) | Year 1 (PLN/mo) |
|---|---|---|---|
| Proassist (3 calendars) | 200-300 | 200-300 | 200-300 |
| Proassist (additional calendars) | — | 100-150 | 200-300 |
| Google Workspace (3-5 users) | 80-135 | 135-200 | 190-270 |
| Website hosting (WordPress, from Mo 6) | — | 50-100 | 50-100 |
| Business internet | 100-150 | 100-150 | 100-150 |
| Phone line (business) | 50-80 | 50-80 | 50-80 |
| WhatsApp Business | 0 | 0 | 0 |
| SMS confirmations (Proassist, ~200 visits/mo) | 0 (included) or ~50 | 0 (included) or ~100 | 0 (included) or ~150 |
| **Total monthly** | **430-665** | **635-1,080** | **790-1,350** |

### One-Time Setup Costs

| Item | Cost (PLN) | When |
|---|---|---|
| Laptops x 2 (admin + founder) | 3,000-4,500 | Day 1 |
| Printer/scanner | 300-500 | Day 1 |
| Internet installation | 0-200 | Day 1 |
| WordPress website (design + setup, if not using Proassist basic) | 0 (Day 1, use Proassist) → 2,000-5,000 (Month 3-6 upgrade) | Month 3-6 |
| RODO documentation (consent forms, DPIA, processing register) | 500-2,000 (legal consultation) | Before opening |
| Additional laptops (as team grows) | 1,500-2,500 each | Month 6, Month 9 |
| **Total one-time (Year 1)** | **5,300-14,700** |

### Hidden Costs

| Cost | Estimate (PLN) | Frequency | Notes |
|---|---|---|---|
| Staff training on Proassist | 0 (Proassist provides onboarding support) | Once | Proassist offers implementation support |
| Template creation (treatment plans, progress tracking) | Founder's time (8-16 hours) | Once | No cash cost, but significant time |
| Care coordinator time for technology management | ~10% of coordinator's work hours | Ongoing | The human cost of maintaining coordination documents |
| RODO annual compliance review | 500-1,500 | Annual | Legal review of processing activities and compliance |
| Software version updates / training on new features | Staff time (~2 hours/quarter) | Quarterly | Staying current with Proassist updates |
| Data migration (if switching from previous tools) | 0-1,000 (Medfile offers free migration; Proassist up to 30 days) | Once | Depends on starting point |

### Total Cost of Technology (Year 1)

| Category | Estimate (PLN) |
|---|---|
| Monthly recurring (12 months, average) | 7,800-13,200 |
| One-time setup | 5,300-14,700 |
| Hidden costs | 1,500-4,000 |
| **Year 1 total** | **14,600-31,900** |

For context, the Phase 1 feasibility assessment budgeted 3,000-8,000 PLN for initial technology setup and 500-800 PLN/month recurring. This plan's Day 1 setup cost (3,300-5,200 PLN) and Day 1 monthly cost (430-665 PLN) fit within that budget. Year 1 costs push the monthly average to 650-1,100 PLN as the team grows — slightly above the original budget but proportional to revenue growth.

---

## 9. Implementation Timeline

### Pre-Opening (8-14 Weeks Before Day 1)

| Week | Activity | Owner | Dependency |
|---|---|---|---|
| -14 to -12 | Sign up for Proassist free trial. Evaluate scheduling, EDM, and invoicing features. In parallel, trial Medfile. | Founder | None |
| -12 to -10 | Select PMS (Proassist or Medfile). Sign 12-month contract. Begin configuration: set up therapist calendars, services, pricing, appointment types. | Founder + Admin | PMS trial complete |
| -10 to -8 | Set up Google Workspace. Configure email (@centername.pl), shared drive structure, and document templates. | Founder / IT-savvy admin | None |
| -10 to -8 | Create RODO documentation: consent forms, privacy policy, DPIA, processing register, DPA with Proassist and Google. | Founder + Legal advisor | Legal input needed |
| -8 to -6 | Purchase hardware (laptops, printer). Set up internet at the center. Configure devices (encryption, passwords, cloud accounts). | Admin | Center lease signed |
| -8 to -6 | Create treatment plan template, case conference template, progress tracking template in Google Docs/Sheets. | Founder | Google Workspace ready |
| -6 to -4 | Activate online booking on Proassist. Set up WhatsApp Business account. Configure SMS reminders. | Admin | PMS configured |
| -6 to -4 | Build initial website (Proassist basic or simple WordPress). Include: services, therapist profiles, location, contact, booking link. | Admin / founder (or freelance designer) | Content ready |
| -4 to -2 | Staff training on Proassist (scheduling, session notes, invoicing). Training on Google Drive templates and coordination workflow. | All staff | Staff hired; systems configured |
| -2 to 0 | Test full workflow end-to-end: parent contacts center → booking → intake form → session note → debrief → progress tracking. Fix issues. | All staff | Everything set up |
| Day 1 | Go live. | All | Everything above |

### Month 1-3 (Stabilize)

| Activity | When | Notes |
|---|---|---|
| Monitor Proassist adoption — are therapists entering session notes consistently? | Week 2-4 | Address resistance early. Voice-to-text feature may help. |
| Refine templates based on actual use | Month 1-2 | Treatment plan template will need adjustment after real cases. |
| Set up NPS / feedback collection (Google Forms) | Month 2 | Simple post-visit survey sent via WhatsApp link. |
| Begin tracking metrics in Google Sheets | Month 1 | Utilization, sessions/week, client count, referral source. |

### Month 3-6 (Extend)

| Activity | When | Notes |
|---|---|---|
| Upgrade website to WordPress (SEO, blog, therapist profiles) | Month 3-4 | Proassist basic site is fine for launch but limits SEO/content. |
| Add calendars for new therapists (psychologist, psychiatrist) | As hired | Proassist per-calendar pricing. |
| Set up Google Forms for online intake questionnaires | Month 4-5 | Pre-visit forms parents fill out at home. |
| Begin online parent consultations via Google Meet | Month 5-6 | For working parents who cannot visit for progress reviews. |

### Month 6-12 (Optimize)

| Activity | When | Notes |
|---|---|---|
| Evaluate technology stack: what's working, what's friction? | Month 6 | Structured review with all staff. |
| Set up B2B tracking (Google Sheet or HubSpot Free) | Month 6-7 | As school partnerships begin. |
| Consider ZnanyLekarz (Docplanner) listing | Month 6-8 | For patient discovery; may integrate with MyDr if switching PMS. |
| Evaluate need for parent portal | Month 9-12 | Only if WhatsApp-based communication is demonstrably insufficient. |
| Document all technology SOPs | Month 10-12 | How to use Proassist, how to update treatment plans, how to generate progress reports. |

### 12-Month Technology Roadmap Summary

```
MONTH    1    2    3    4    5    6    7    8    9   10   11   12
         │    │    │    │    │    │    │    │    │    │    │    │
Proassist ████████████████████████████████████████████████████████
G.Worksp. ████████████████████████████████████████████████████████
WhatsApp  ████████████████████████████████████████████████████████
Proassist web  ████████░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░
WordPress site           ████████████████████████████████████████
Online intake forms               ████████████████████████████████
Google Meet consults                   ████████████████████████████
B2B tracking                                ██████████████████████
ZnanyLekarz                                   ████████████████████
SOP documentation                                        █████████
Portal evaluation                                             ████

█ = Active    ░ = Being replaced/deprecated
```

---

## 10. Technology Risks

| # | Risk | Likelihood | Impact | Mitigation |
|---|---|---|---|---|
| 1 | **Therapist non-adoption of session notes** — Therapists skip Proassist notes or write minimal entries, undermining coordination | HIGH | HIGH | Make session notes a non-negotiable job requirement. Demonstrate voice-to-text feature. Care coordinator monitors completion daily for first 3 months. |
| 2 | **Coordination template fatigue** — Therapists stop updating treatment plans and progress sheets because it feels like "extra paperwork" | HIGH | HIGH | Keep templates minimal (5 min/update). Demonstrate to therapists that the documents help them, not just parents. Care coordinator as the discipline layer. Discuss in weekly team meetings. |
| 3 | **Proassist outage or data loss** — Cloud provider has extended downtime | LOW | HIGH | Proassist provides automated backups. Keep a paper fallback for 1-2 days of scheduling. Google Workspace is a separate provider (not correlated downtime). |
| 4 | **RODO breach — unauthorized access to children's data** | LOW | CRITICAL | 2FA on all accounts. Access control matrix enforced. Regular review of who has access to what. Encrypted devices. Staff training on data handling. |
| 5 | **WhatsApp policy change disrupts parent communication** | LOW | MEDIUM | WhatsApp Business is stable for small businesses. If policy changes, migrate to SMS or email for the affected communication type. No lock-in. |
| 6 | **Internet outage at center** | MEDIUM | MEDIUM | Mobile phone hotspot as backup (cloud systems work on any connection). Ensure at least one staff member has a data plan sufficient for Proassist access. |

---

## Appendix A: Product Links and Pricing References

| Product | Website | Pricing Model | Estimated Cost |
|---|---|---|---|
| Proassist | [proassist.pl](https://proassist.pl/) | Per-calendar, 12-month contract | ~150-300 PLN/mo for 3-5 calendars (use [calculator](https://proassist.pl/kalkulator/)) |
| Medfile | [medfile.pl](https://www.medfile.pl/) | Per-user, free tier available | Free (50 patients) → paid tiers ([cennik](https://www.medfile.pl/cennik)) |
| MyDr EDM | [pro.mydr.pl](https://pro.mydr.pl/) | Per-account | [cennik](https://pro.mydr.pl/cennik) |
| Google Workspace | [workspace.google.com](https://workspace.google.com/) | Per-user/month | ~27 PLN/user/mo (Business Starter) |
| WhatsApp Business | [business.whatsapp.com](https://business.whatsapp.com/) | Free (small business) | 0 PLN |
| WordPress hosting | Various (e.g., home.pl, OVH.pl, zenbox.pl) | Monthly | 30-100 PLN/mo |

## Appendix B: RODO Documentation Checklist (Pre-Opening)

- [ ] Data Processing Impact Assessment (DPIA) — completed and documented
- [ ] Record of Processing Activities (ROPA) — created and maintained
- [ ] Data Processing Agreement (DPA) with Proassist — executed
- [ ] Data Processing Agreement (DPA) with Google — reviewed (Google provides standard DPA)
- [ ] Parent consent form for children's health data processing — drafted and reviewed by legal advisor
- [ ] Privacy policy for website and services — published
- [ ] Staff data protection training — completed (all clinical + admin staff)
- [ ] Access control policy — documented (who can access what)
- [ ] Breach notification procedure — documented
- [ ] Data retention schedule — documented and communicated to staff
- [ ] Appointment of Data Protection Officer — NOT required for small practices without large-scale processing, but recommended to designate a responsible person internally

## Appendix C: Coordination Template Examples

### Treatment Plan Template (Google Doc — per child)

```
TREATMENT PLAN — [Child Name]
Last updated: [Date]
Next review: [Date + 3 months]
Care Coordinator: [Name]

DIAGNOSTIC SUMMARY
- Diagnosis: [e.g., ASD Level 1 (F84.0), Sensory Processing Disorder]
- Diagnosed by: [Clinician name, date]
- Key findings: [2-3 sentences from diagnostic report]

CURRENT THERAPY PLAN
┌─────────────────────────────────────────────────────┐
│ Modality: Sensory Integration Therapy               │
│ Therapist: [Name]                                   │
│ Frequency: 2x/week (Tuesday 15:00, Thursday 15:00)  │
│ Current Goals:                                       │
│   1. [Specific, measurable goal]                    │
│   2. [Specific, measurable goal]                    │
│ This Week's Focus: [Updated weekly by therapist]    │
│ Progress Notes: [Updated weekly by therapist]       │
└─────────────────────────────────────────────────────┘
┌─────────────────────────────────────────────────────┐
│ Modality: Speech Therapy                            │
│ Therapist: [Name]                                   │
│ Frequency: 1x/week (Wednesday 16:00)                │
│ Current Goals:                                       │
│   1. [Specific, measurable goal]                    │
│   2. [Specific, measurable goal]                    │
│ This Week's Focus: [Updated weekly by therapist]    │
│ Progress Notes: [Updated weekly by therapist]       │
└─────────────────────────────────────────────────────┘

CROSS-SPECIALIST NOTES
- [Date]: [Observation from one therapist relevant to another's work]
- [Date]: [Agreed adjustment based on case conference]

PARENT COMMUNICATION LOG
- [Date]: Sent quarterly progress report. Parent questions: [...]
- [Date]: Parent reported [observation at home]. Shared with team.
```

### Case Conference Template (Google Doc)

```
CASE CONFERENCE NOTES
Child: [Name]
Date: [Date]
Attendees: [Names and roles]
Duration: [15-20 min]

THERAPIST UPDATES (2-3 min each)
SI Therapy ([Name]):
- Progress since last conference: [...]
- Current focus: [...]
- Concerns or observations: [...]

Speech Therapy ([Name]):
- Progress since last conference: [...]
- Current focus: [...]
- Concerns or observations: [...]

Psychology ([Name]):
- Progress since last conference: [...]
- Current focus: [...]
- Concerns or observations: [...]

CROSS-SPECIALIST DISCUSSION
- [Key observations across modalities]
- [Alignment or conflicts in approach]

DECISIONS & ACTION ITEMS
- [ ] [Action] — Owner: [Name] — Due: [Date]
- [ ] [Action] — Owner: [Name] — Due: [Date]

PLAN ADJUSTMENTS
- [Any changes to goals, frequency, or approach]

NEXT CONFERENCE: [Date]
```

---

*End of Technology Plan. This document should be reviewed by the Legal Advisor for RODO compliance validation and by the Operations Specialist for workflow feasibility.*
