# Security-Compliance Alignment Review

*Prepared by: Security Specialist*
*Phase: 3 — Legal & Risk Assessment*
*Date: February 2026*

---

## Executive Summary

This review maps the security controls identified in Phase 2 against the specific regulatory requirements applicable to a children's therapy center in Warsaw, Poland. The center operates under a layered regulatory framework: the EU General Data Protection Regulation (GDPR / Regulation 2016/679), the Polish RODO implementation (Ustawa z dnia 10 maja 2018 r. o ochronie danych osobowych), Polish healthcare legislation (Ustawa o prawach pacjenta i Rzeczniku Praw Pacjenta; Ustawa o dzialalnosci leczniczej), Sanepid (State Sanitary Inspection) requirements, and professional codes of conduct for therapists and psychologists.

Phase 2 produced a strong security baseline. However, this alignment review identifies **7 specific gaps** where Phase 2 controls do not fully satisfy regulatory requirements, and **3 areas** where additional controls are needed that Phase 2 did not address. None are showstoppers, but several must be resolved before the center opens.

---

## 1. Control-to-Regulation Mapping

### 1.1 Data Protection Controls

| # | Phase 2 Security Control | Regulation | Article/Section | Status |
|---|---|---|---|---|
| C1 | DPIA completion before processing | GDPR | Art. 35(1), (3)(a), (3)(b) | **Compliant** — Phase 2 correctly identifies DPIA as mandatory and budgets for it |
| C2 | Record of Processing Activities (ROPA) | GDPR | Art. 30(1) | **Compliant** — listed as Day 1 requirement |
| C3 | DPA with Proassist | GDPR | Art. 28(3) | **Compliant** — listed as Day 1 requirement |
| C4 | DPA with Google (Data Processing Amendment) | GDPR | Art. 28(3) | **Compliant** — listed as Day 1 requirement |
| C5 | 5 separated consent forms | GDPR | Art. 6(1)(a), Art. 7, Art. 8, Art. 9(2)(a) | **Partial** — see Gap G1 below |
| C6 | Parental consent (children under 16) | GDPR / Polish RODO | Art. 8(1); Polish age threshold = 16 | **Compliant** — Phase 2 correctly identifies Polish age threshold |
| C7 | Data protection contact designation | GDPR | Art. 37-39 (DPO decision) | **Compliant** — documented decision not to appoint DPO with threshold triggers |
| C8 | Breach notification to UODO (72 hrs) | GDPR / Polish RODO | Art. 33(1) | **Compliant** — Phase 2 incident response procedure maps correctly |
| C9 | Breach notification to data subjects | GDPR | Art. 34(1) | **Compliant** — procedure addresses high-risk notification |
| C10 | Breach register | GDPR | Art. 33(5) | **Compliant** — listed as Day 1 requirement |
| C11 | Data subject rights procedures | GDPR | Art. 15-22 | **Gap** — see Gap G2 below |
| C12 | Data retention periods documented | GDPR / Polish healthcare law | Art. 5(1)(e); Ustawa o prawach pacjenta Art. 29 | **Partial** — see Gap G3 below |
| C13 | Lawful basis documented per data type | GDPR | Art. 6, Art. 9 | **Compliant** — Phase 2 table maps each data type to lawful basis |

### 1.2 Technical Controls

| # | Phase 2 Security Control | Regulation | Article/Section | Status |
|---|---|---|---|---|
| C14 | Full-disk encryption (all laptops) | GDPR | Art. 32(1)(a) — encryption | **Compliant** — Day 1 requirement |
| C15 | 2FA on Google Workspace | GDPR | Art. 32(1)(b) — ability to ensure confidentiality | **Compliant** — enforced domain-wide |
| C16 | 2FA on Proassist (or compensating controls) | GDPR | Art. 32(1)(b) | **Partial** — Phase 2 flags uncertainty; verification required |
| C17 | Google Workspace EU data residency | GDPR | Art. 44-49 (cross-border transfers) | **Partial** — see Gap G4 and Section 6 |
| C18 | Google Drive sharing restrictions | GDPR | Art. 32(1)(b), Art. 25 (data protection by design) | **Compliant** — domain-wide "Restricted" default |
| C19 | Auto-lock (5 min inactivity) | GDPR | Art. 32(1)(b) | **Compliant** |
| C20 | Password policy (14+ chars, password manager) | GDPR | Art. 32(1)(b) | **Compliant** |
| C21 | Access control matrix (role-based) | GDPR | Art. 32(1)(b); Art. 25 (data minimization by design) | **Compliant** |
| C22 | Quarterly access reviews | GDPR | Art. 32(1)(d) — regular testing and evaluation | **Compliant** |
| C23 | Employee departure access revocation (24 hrs) | GDPR | Art. 32(1)(b) | **Compliant** — checklist provided |

### 1.3 Physical Security Controls

| # | Phase 2 Security Control | Regulation | Article/Section | Status |
|---|---|---|---|---|
| C24 | Electronic entry control | GDPR Art. 32(1)(b); Sanepid | Physical access control | **Compliant** |
| C25 | CCTV (entrance/waiting only, no therapy rooms) | GDPR Art. 6(1)(f); Polish RODO Art. 222-223 Labour Code | Legitimate interest; employee monitoring rules | **Partial** — see Gap G5 |
| C26 | Locked cabinets for diagnostic materials | GDPR Art. 32(1)(b); Sanepid | Physical data security | **Compliant** |
| C27 | Locked filing cabinet (paper records) | Polish healthcare law; GDPR Art. 32(1)(b) | Ustawa o prawach pacjenta Art. 24(2) | **Compliant** |
| C28 | Screen privacy (positioning + filters) | GDPR Art. 25(1) — data protection by design | Privacy by design | **Compliant** |
| C29 | Clean desk policy | GDPR Art. 32(1)(b) | Confidentiality of processing | **Compliant** |
| C30 | Paper shredding (cross-cut) | GDPR Art. 17 (right to erasure); Art. 32 | Secure destruction | **Compliant** |
| C31 | No therapy room cameras | GDPR Art. 5(1)(c) — data minimization | Proportionality | **Compliant** — correct decision |
| C32 | Visitor/third-party access controls | GDPR Art. 32(1)(b) | Physical access restrictions | **Compliant** |
| C33 | Cleaning staff confidentiality clause | GDPR Art. 32(4); Art. 28 | Staff confidentiality obligations | **Compliant** |

### 1.4 Organizational Controls

| # | Phase 2 Security Control | Regulation | Article/Section | Status |
|---|---|---|---|---|
| C34 | Staff RODO training (pre-opening) | GDPR Art. 39(1)(b); Art. 32(4) | Awareness and training | **Compliant** |
| C35 | Annual security refresher | GDPR Art. 32(1)(d) | Regular evaluation | **Compliant** |
| C36 | Confidentiality agreements (all staff) | GDPR Art. 32(4); Polish Labour Code | Binding confidentiality | **Compliant** |
| C37 | Acceptable Use Policy | GDPR Art. 32 | Organizational measures | **Compliant** |
| C38 | Device Security Policy | GDPR Art. 32 | Technical and organizational measures | **Compliant** |
| C39 | Social Media Policy | GDPR Art. 5(1)(f) — integrity and confidentiality | Prevent inadvertent disclosure | **Compliant** |
| C40 | WhatsApp usage policy (logistics only) | GDPR Art. 25(1) — data protection by design | Minimize clinical data on consumer platform | **Compliant** |
| C41 | Incident response procedure | GDPR Art. 33, 34; Polish RODO | Breach management | **Compliant** |
| C42 | BYOD policy | GDPR Art. 32 | Endpoint security | **Compliant** |

### 1.5 Polish Healthcare-Specific Controls

| # | Phase 2 Security Control | Regulation | Article/Section | Status |
|---|---|---|---|---|
| C43 | Medical documentation retention (20 years) | Ustawa o prawach pacjenta | Art. 29(1) | **Partial** — see Gap G3 |
| C44 | Patient rights information | Ustawa o prawach pacjenta | Art. 11-12 | **Gap** — see Gap G6 |
| C45 | Professional secrecy obligations | Ustawa o zawodzie psychologa | Art. 14 | **Partial** — referenced in confidentiality agreements but not explicitly mapped |
| C46 | Sanepid facility compliance | Rozporzadzenie MZ (healthcare facility regulations) | Various | **Gap** — see Gap G7 |

---

## 2. Identified Gaps

### Gap G1: Consent Form Completeness (MEDIUM-HIGH)

**Phase 2 control**: 5 consent forms identified (health data, cross-therapist sharing, WhatsApp, school sharing, marketing).

**Regulatory gap**: Phase 2 consent forms do not explicitly address:

- **CCTV consent/notification**: If CCTV covers the waiting area where parents and children are recorded, a separate information notice is required under Art. 13 GDPR and Polish surveillance rules (Art. 222^2-222^3 Labour Code for employees; general Art. 13 GDPR obligation for visitors). A visible sign at entry is legally required stating: purpose, controller identity, retention period, and access rights.
- **Proassist online portal consent**: If parents access any Proassist patient portal to view records or book appointments, a separate privacy notice for that digital service is needed.
- **Explicit Art. 9(2)(a) consent form language**: While Phase 2 correctly notes that Art. 9(2)(h) (healthcare purposes) provides an independent legal basis, the consent forms should explicitly reference Art. 9(2)(a) as a supplementary basis for activities that go beyond direct healthcare delivery (e.g., cross-therapist sharing for the coordination model, which extends beyond a single treatment relationship).

**Recommendation**: Expand the consent form suite. Add CCTV information notice (posted at entrance). Ensure consent forms contain explicit Art. 9(2)(a) language for coordination-model data sharing. Have the Legal Advisor draft these before opening.

### Gap G2: Data Subject Rights Procedures (MEDIUM)

**Phase 2 control**: Consent forms mention data subject rights (access, rectification, erasure, portability, complaint to UODO).

**Regulatory gap**: Phase 2 does not define the **operational procedures** for handling data subject requests. Under GDPR Art. 12(3), the controller must respond within **one month** (extendable to three months for complex requests). Specific gaps:

- No template response letters for access requests (Art. 15)
- No procedure for verifying the identity of the requesting parent (to prevent unauthorized access — a parent in a custody dispute requesting the other parent's contact records, for example)
- No procedure for handling erasure requests that conflict with medical record retention obligations (Art. 17(3)(c) — erasure does not apply where processing is necessary for healthcare purposes; the center must explain this to parents)
- No procedure for data portability (Art. 20) — how to export a child's complete record from Proassist in a structured, machine-readable format

**Recommendation**: Create a "Data Subject Request Handling Procedure" — a 2-page document specifying: who receives requests, identity verification steps, response timeline tracking, template responses for each right, and escalation to legal advisor for complex cases (custody disputes, erasure conflicts). Estimated effort: 4-6 hours with legal advisor.

### Gap G3: Data Retention Schedule Specificity (MEDIUM)

**Phase 2 control**: References 20-year retention under Polish medical records law and "until child turns 30, whichever is longer."

**Regulatory gap**: The retention schedule needs more granularity:

- **Medical documentation**: 20 years from end of calendar year of last entry (Ustawa o prawach pacjenta, Art. 29(1)). For children, this often means retention until the child is ~38-40 years old.
- **Children who die before age 2**: Records retained for 30 years from date of death (Art. 29(1) point 4 — specific provision).
- **Financial/billing records**: 5 years under Polish tax law (Ordynacja podatkowa).
- **CCTV footage**: Maximum 30 days recommended (Phase 2 states this, which is compliant).
- **WhatsApp messages**: Phase 2 recommends quarterly purge after 6 months. This is acceptable but must be documented in the retention schedule with justification.
- **Google Drive documents**: No retention period specified for coordination documents (shared treatment plans, case conference notes). These constitute medical documentation and must follow the 20-year rule.
- **Email correspondence with parents**: No retention period specified. If emails contain clinical information, they are part of the medical record (20 years). Administrative emails (scheduling) can follow a shorter retention (3 years recommended).
- **Employee records**: 10 years after end of employment under Polish Labour Code (for contracts from 2019 onwards).

**Recommendation**: Create a formal Data Retention Schedule (table format) covering every data category, the applicable retention period, the legal basis for retention, and the deletion procedure. This is a ROPA component that UODO will expect to see.

### Gap G4: Google Workspace Cross-Border Transfer Documentation (HIGH)

**Phase 2 control**: Identified the need for EU data residency configuration and Google DPA acceptance.

**Regulatory gap**: Phase 2 does not address the **legal mechanism** for Google's data transfers. Even with EU data residency configured for primary storage, Google may process data in non-EU jurisdictions for maintenance, support, or infrastructure reasons. Since the Schrems II ruling (Case C-311/18), reliance on Standard Contractual Clauses (SCCs) alone is insufficient without a **Transfer Impact Assessment (TIA)**. Specifics:

- Google's Data Processing Amendment includes SCCs, but the center (as data controller) is obligated to verify that SCCs provide adequate protection in practice.
- The center must document a TIA for Google Workspace covering: (a) the nature of the data (children's health data — highest sensitivity), (b) the jurisdictions where Google may process it, (c) the legal framework in those jurisdictions (particularly US FISA Section 702 / EO 12333 surveillance), (d) supplementary measures (encryption, data residency configuration, Google's technical safeguards), and (e) the assessment conclusion.
- The same analysis applies to WhatsApp / Meta — see Section 6.

**Recommendation**: Prepare a Transfer Impact Assessment for both Google and Meta/WhatsApp. This can be a concise document (3-5 pages) covering both processors. The DPIA consultant should include this in the DPIA scope. Without this documentation, the center's use of Google Workspace and WhatsApp for any data connected to children is legally vulnerable. This is the single highest-priority compliance gap.

### Gap G5: CCTV Regulatory Compliance (LOW-MEDIUM)

**Phase 2 control**: CCTV at entrance and waiting area. 30-day retention.

**Regulatory gap**:

- **Employee notification**: Under Polish Labour Code Art. 222^2, employees must be informed about CCTV monitoring in writing at least 2 weeks before activation. This must be included in the employment regulations (regulamin pracy) or individual notice.
- **CCTV-specific ROPA entry**: The CCTV system is a separate processing activity that must appear in the Record of Processing Activities with its own lawful basis (Art. 6(1)(f) — legitimate interest), purpose, retention period, and access controls.
- **No audio recording**: Polish law prohibits audio recording in the workplace without explicit consent. Ensure CCTV is video-only.
- **CCTV access restrictions**: Phase 2 does not specify who can view CCTV footage or the access control mechanism. Only the clinical director and admin should have access, with viewing logged.
- **CCTV signage**: As noted in Gap G1, visible signage is required before the monitored area.

**Recommendation**: Add CCTV to the ROPA. Prepare an employee CCTV notification. Install signage. Ensure video-only recording. Restrict and log access to footage.

### Gap G6: Patient Rights Information Display (LOW)

**Phase 2 control**: Not addressed.

**Regulatory gap**: Under Ustawa o prawach pacjenta (Art. 11-12), healthcare facilities must make patient rights information visibly available at the facility. For a children's center, this includes:

- Right to information about health status (in age-appropriate manner for children, and fully for parents/guardians)
- Right to medical documentation access
- Right to complain to the Patients' Rights Ombudsman (Rzecznik Praw Pacjenta)
- Right to consent to / refuse treatment
- Right to privacy during treatment

This is a Sanepid inspection item. A laminated poster or notice in the waiting area satisfies the requirement.

**Recommendation**: Prepare and display patient rights information in the waiting area. Include RODO data subject rights alongside healthcare patient rights. Cost: minimal (printing). Effort: 1-2 hours.

### Gap G7: Sanepid Facility Security Requirements (MEDIUM)

**Phase 2 control**: Phase 2 references Sanepid compliance generally but does not map specific Sanepid requirements for a healthcare facility.

**Regulatory gap**: Sanepid (Panstwowa Inspekcja Sanitarna) has specific requirements for healthcare facilities that overlap with security:

- **Separate zones**: Clinical areas must be separated from administrative/public areas. Phase 2 facility design appears to satisfy this (therapy rooms separate from reception/admin).
- **Handwashing facilities**: Required in or immediately adjacent to each therapy room. Must be documented for Sanepid inspection.
- **Waste management**: Medical waste (if any — therapy centers generate minimal medical waste, but diagnostic materials like used gloves, any biological samples) must follow medical waste disposal regulations. For this center, standard waste with a medical waste contract for any applicable items.
- **Ventilation**: Therapy rooms must meet ventilation standards. Natural ventilation (openable windows) is usually sufficient for non-procedural spaces.
- **Emergency exits and fire safety**: Fire safety certificate (zaswiadczenie PSP) required before opening. Phase 2 mentions this.
- **Accessibility**: Wheelchair access required under Polish construction law and disability rights legislation. Phase 2 mentions this.
- **Documentation for inspection**: The center must have a file ready for Sanepid inspection containing: facility registration, staff qualifications, hygiene procedures, waste management contract, fire safety certificate, and data protection documentation summary.

**Recommendation**: Create a Sanepid inspection readiness checklist. Ensure facility design and fit-out meet all listed requirements. Budget for pre-opening Sanepid consultation if the founder has not been through this process before. This is blocking for opening — Sanepid approval is required before the center can legally operate.

---

## 3. Audit Trail Requirements

### 3.1 What Must Be Logged

Under GDPR Art. 5(2) (accountability principle) and Art. 30 (records of processing), the center must be able to demonstrate compliance at any time. For a children's health data processor, UODO will expect the following audit trails:

| Audit Area | What Must Be Logged | System | Retention Period | Status |
|---|---|---|---|---|
| **Patient record access** | Who accessed which patient record and when | Proassist | Life of record (20 years minimum) | **Uncertain** — Phase 2 flags Proassist audit logging as "unknown." Must be verified. |
| **Patient record modifications** | Who modified what and when (create, edit, delete) | Proassist | Life of record | **Uncertain** — same as above |
| **File access (clinical docs)** | Who accessed/edited Google Drive clinical files | Google Workspace | Google retains audit logs 6 months (Admin Console) | **Gap** — 6-month audit log retention is insufficient for 20-year records. See 3.2. |
| **Login/authentication events** | Successful and failed logins to Proassist and Google | Proassist / Google Admin | Proassist: unknown; Google: 6 months | **Partial** |
| **Consent records** | Date, form version, who consented, what was consented to | Manual register or Proassist | Life of patient relationship + 5 years | **Not yet built** — must be designed |
| **Data subject requests** | Request received, type, response date, outcome | Manual register | 5 years after resolution | **Not yet built** |
| **Breach register** | All incidents per GDPR Art. 33(5) | Spreadsheet (restricted access) | Indefinite (regulatory best practice) | **Planned** — Phase 2 lists as Day 1 requirement |
| **Access grants/revocations** | Who was given/removed access to what and when | Manual register + system logs | Duration of employment + 10 years | **Not yet built** |
| **CCTV access log** | Who viewed footage and when | Manual register | 30 days (aligned with footage retention) | **Not yet built** |
| **Training records** | Who completed what training and when | Manual register | Duration of employment + 10 years | **Planned** — Phase 2 mentions documenting attendance |
| **DPIA version history** | All versions, reviews, and updates | Document versioning (Google Drive) | Indefinite | **Not yet built** |

### 3.2 Google Workspace Audit Log Limitation

Google Workspace Admin Console retains audit logs for 6 months only (Business Standard tier; Business Starter may be less). For a center processing children's health data with 20-year retention obligations, this creates a significant compliance gap:

- If UODO investigates an incident that occurred 18 months ago, the center cannot produce access logs from Google Workspace.
- If a parent requests information about who accessed their child's treatment plan 2 years ago, the center cannot answer.

**Mitigation options** (in order of preference):

1. **Export Google Workspace audit logs monthly** to a separate archive (Google Sheets or CSV stored in a restricted folder). This is manual but feasible for a small team. Assign to admin as a monthly task.
2. **Upgrade to Google Workspace Enterprise** — extended log retention (up to 10 years with Google Vault). However, this significantly increases cost and is disproportionate for a 3-5 person team.
3. **Accept the gap and document it** — note in the DPIA that Google Workspace audit logs are retained for 6 months and that compensating controls (access control matrix, quarterly reviews) reduce the risk. This is defensible but not ideal.

**Recommendation**: Option 1 — monthly audit log export. Low cost, adequate for compliance. Include in admin's monthly task checklist.

### 3.3 Proassist Audit Trail Verification

Phase 2 flagged Proassist's audit logging capability as unknown. This must be verified before signing the contract:

- **Minimum requirement**: Proassist must log who accessed which patient record and when. Without this, the center cannot demonstrate compliance with the accountability principle for its core clinical records.
- **Ideal**: Proassist logs all CRUD operations (create, read, update, delete) on patient records with user ID, timestamp, and changed fields.
- **If Proassist lacks audit logging**: This is a significant deficiency. Options: (a) request Proassist to enable it (they may have it but not expose it by default), (b) implement a manual access log (impractical long-term), or (c) evaluate alternative PMS systems with audit logging. Given the sensitivity of children's health data, lack of audit logging should be a deal-breaker for the PMS selection.

---

## 4. Incident Response & Breach Notification

### 4.1 Phase 2 Alignment with RODO Notification Obligations

Phase 2's incident response procedure is **well-structured and largely compliant**. The mapping:

| GDPR Requirement | Phase 2 Coverage | Compliance Status |
|---|---|---|
| **Art. 33(1)**: Notify UODO within 72 hours | Phase 3 of incident response (24-72 hours) correctly targets this | **Compliant** |
| **Art. 33(2)**: Processor must notify controller without undue delay | Relevant for Proassist and Google — if they detect a breach, they must notify the center. Must be specified in DPAs. | **Partial** — DPAs must include processor breach notification timeline (ideally 24 hours, maximum 48 hours) |
| **Art. 33(3)**: Notification content (nature, categories, numbers, consequences, measures) | Phase 2 covers all required content in the assessment documentation step | **Compliant** |
| **Art. 33(5)**: Document all breaches in breach register | Phase 2 establishes breach register as Day 1 requirement | **Compliant** |
| **Art. 34(1)**: Notify data subjects without undue delay for high-risk breaches | Phase 2 correctly identifies phone call as appropriate notification method for this context | **Compliant** |
| **Art. 34(3)**: Exceptions to individual notification (encryption, measures rendering data unintelligible) | Phase 2 correctly identifies encrypted stolen laptop as potentially not requiring individual notification | **Compliant** |

### 4.2 Gaps in Incident Response

| Gap | Description | Severity |
|---|---|---|
| **No UODO portal registration** | The center must register with UODO's electronic notification system (ePUAP / biznes.gov.pl) before a breach occurs. Registering during a crisis wastes precious hours. | MEDIUM |
| **No pre-drafted UODO notification template** | Under time pressure (72 hours), having a pre-drafted template with the center's details, standard fields, and data protection contact information saves critical time. | LOW |
| **No processor breach notification clause in DPAs** | Phase 2 lists DPAs as required but does not specify the mandatory processor breach notification timeline. The DPA with Proassist must require Proassist to notify the center within 24-48 hours of discovering a breach affecting the center's data. Google's standard DPA includes this, but verify the timeline. | MEDIUM |
| **No clear escalation for UODO inquiries** | If UODO contacts the center (investigation, audit, complaint follow-up), who responds? The clinical director is the data protection contact, but they may need immediate access to a legal advisor. Define an escalation path: clinical director receives inquiry → acknowledges within 24 hours → engages legal advisor within 48 hours. | MEDIUM |
| **No provision for cross-border breach involving Google/Meta** | If the breach originates at Google or Meta (e.g., Google Workspace security incident affecting the center's data), the center is still responsible for UODO notification. The incident response procedure should include a step: "If breach originates at a data processor, request the processor's incident report and use it to prepare the UODO notification." | LOW |

### 4.3 Recommended Additions to Incident Response Procedure

1. **Pre-register with UODO's electronic notification system** — Day 1 requirement.
2. **Draft a UODO notification template** — fill in standing details (controller name, data protection contact, categories of data processed, systems used) so that during a breach only the incident-specific fields need completion.
3. **Add processor breach escalation step** — when a processor reports a breach, the clinical director must: (a) request the processor's full incident report within 24 hours, (b) assess whether the center's data was affected, (c) proceed with standard incident response procedure.
4. **Define UODO inquiry response procedure** — acknowledgment within 24 hours, legal advisor engagement within 48 hours, full response within the deadline specified by UODO (typically 7-30 days depending on the nature of the inquiry).

---

## 5. Children's Data Protections

### 5.1 GDPR Provisions for Children

GDPR provides heightened protection for children through several mechanisms:

| Provision | GDPR Reference | Application to This Center |
|---|---|---|
| **Parental consent for ISS** | Art. 8(1); Polish age = 16 | All data processing consent must come from parent/guardian. Phase 2 addresses this correctly. |
| **Clear, plain language** | Recital 58; Art. 12(1) | Privacy notices and consent forms must use language parents can understand. Avoid legal jargon. Phase 2 does not specify language requirements — **add to consent form specifications**. |
| **Right to erasure for childhood data** | Art. 17(1)(f) | When the child reaches adulthood, they may independently request erasure of data processed during childhood. This conflicts with medical record retention (20 years). The center must be prepared to explain the retention obligation. |
| **Best interests of the child** | Recital 38 | Processing must serve the child's interests. The coordination model inherently serves the child's therapeutic interest — document this. |
| **DPIA required** | Art. 35(3)(b) — vulnerable persons | Children with disabilities are a doubly vulnerable group. The DPIA must specifically address risks to children (not just generic "data subjects"). |

### 5.2 Polish-Specific Protections Beyond GDPR

Polish law adds several layers of protection for children's data in a healthcare context:

| Requirement | Legal Source | Implication | Phase 2 Status |
|---|---|---|---|
| **Parental authority verification** | Kodeks rodzinny i opiekunczy (Family and Guardianship Code), Art. 97-98 | Before processing a child's data, the center must verify that the consenting person has parental authority. In cases of divorced/separated parents, both parents retain authority unless a court has ruled otherwise. **The center must ask about custody arrangements and document them.** | **Not addressed** — Gap. Add custody verification to intake procedure. |
| **Mandatory reporting of child abuse** | Kodeks karny Art. 304; Ustawa o przeciwdzialaniu przemocy domowej | Healthcare professionals are mandated reporters. If a therapist suspects abuse, they are legally required to report to appropriate authorities (police, family court, social services). This creates a data processing activity that overrides parental consent. | **Not addressed** — Gap. Add mandatory reporting protocol to policies. This is not optional. |
| **Child's right to be heard** | Kodeks rodzinny Art. 95^1; Convention on the Rights of the Child Art. 12 | Children of sufficient maturity should be informed about data processing in age-appropriate terms. For an ASD/ADHD therapy center, this applies to older children (roughly 10+). | **Not addressed** — Gap. Consider age-appropriate privacy information for children who can understand it. |
| **School data sharing restrictions** | Ustawa o systemie oswiaty; RODO | Sharing diagnostic or therapeutic data with schools requires explicit parental consent (Phase 2 consent form #4 addresses this). However, the center should only share the minimum necessary information — typically a diagnostic opinion and recommendations, not full session notes. | **Partially addressed** — Phase 2 includes consent form but does not specify data minimization for school sharing. |
| **Patients' Rights Ombudsman for children** | Ustawa o prawach pacjenta Art. 31-32; Rzecznik Praw Dziecka | Parents can complain to both UODO (data protection) and the Patients' Rights Ombudsman (healthcare rights). The center should be aware of both complaint channels. | **Not addressed** — informational gap, not a control gap. |
| **Medical documentation of minors** | Rozporzadzenie MZ w sprawie dokumentacji medycznej | Clinical documentation for children must include: identification data of the child (not just parent), identification of the legal guardian, and the guardian's consent to treatment. Documentation standards follow the same regulations as adult healthcare but with additional guardian identification requirements. | **Partially addressed** — Phase 2 covers retention but not the specific content requirements for children's medical records. |

### 5.3 Practical Implications

The most significant Polish-specific gap is **parental authority verification** for custody-split families. In Poland, approximately 25-30% of children in therapy come from separated or divorced families. The center will encounter scenarios where:

- One parent brings the child and consents; the other parent later objects to treatment or data processing
- A parent with restricted custody attempts to access the child's records
- A new partner or grandparent brings the child without formal authorization

**Recommendation**: The intake procedure must include:
1. Question about custody arrangements (joint authority, sole authority, court-ordered restrictions)
2. Collection of relevant court documents if custody is restricted
3. Default assumption of joint parental authority unless court documentation states otherwise
4. Both parents' contact information collected (even if only one parent is the primary contact)
5. A policy for handling disputed consent (if one parent consents and the other objects, the center should seek legal guidance before proceeding)

---

## 6. Cross-Border Data Transfer Assessment

### 6.1 Overview

The center uses two services that involve cross-border data transfers:

| Service | Provider | HQ | Data Processing Locations | Data Transferred |
|---|---|---|---|---|
| **Google Workspace** | Google LLC (Alphabet) | USA | EU (if data region configured), USA (support/maintenance), other Google data centers | Treatment plans, case conference notes, progress tracking, email, admin documents |
| **WhatsApp Business** | Meta Platforms Ireland Ltd (Meta) | Ireland (EU entity), USA (parent company) | EU and USA | Parent phone numbers, message content (scheduling), timestamps, device metadata |

### 6.2 Legal Framework Post-Schrems II

Since the Schrems II ruling (July 2020), transfers of personal data from the EU/EEA to the United States cannot rely solely on the Privacy Shield (invalidated). The current legal mechanisms are:

1. **EU-US Data Privacy Framework (DPF)** — adopted July 2023 via EU adequacy decision. Both Google and Meta are certified under the DPF. This provides a valid legal basis for transfers to the US **for as long as the adequacy decision remains in force**.
2. **Standard Contractual Clauses (SCCs)** — fallback mechanism. Both Google and Meta incorporate SCCs in their DPAs.
3. **Transfer Impact Assessment (TIA)** — even with DPF/SCCs, EDPB guidance recommends controllers assess whether the legal framework in the recipient country provides adequate protection in practice.

### 6.3 Google Workspace Assessment

| Factor | Assessment |
|---|---|
| **DPF certification** | Google LLC is certified under the EU-US Data Privacy Framework. Valid legal basis as of February 2026. |
| **SCCs** | Google's Data Processing Amendment includes SCCs (2021 version) as a supplementary mechanism. |
| **EU data residency** | If configured (requires Business Standard or higher), primary data storage is in EU data centers. However, Google may access data from non-EU locations for support, maintenance, and infrastructure purposes. |
| **Encryption** | Google encrypts data in transit (TLS) and at rest (AES-256). Google holds the encryption keys — data is accessible to Google for processing. |
| **US government access risk** | Google is subject to FISA Section 702 and may be compelled to produce data for US intelligence purposes. The DPF provides additional safeguards (proportionality, necessity, redress mechanism via Data Protection Review Court). However, the DPF is subject to ongoing legal challenges and could be invalidated (as Privacy Shield was). |
| **Risk level for children's health data** | **MEDIUM-HIGH**. Children's health data is the most sensitive category. While DPF provides a valid legal basis today, the combination of data sensitivity and legal uncertainty warrants additional safeguards. |

**Recommendations for Google Workspace**:
1. Configure EU data residency (upgrade to Business Standard if needed) — **mandatory**
2. Document DPF reliance in the ROPA and DPIA
3. Prepare a contingency plan if DPF is invalidated: migrate clinical data to an EU-only solution (e.g., self-hosted Nextcloud or EU-based alternative) within 6 months of invalidation
4. Consider Google Client-Side Encryption (CSE) for the most sensitive clinical documents (diagnostic reports, treatment plans) — this would prevent Google from accessing the content. However, CSE has usability limitations (no mobile editing, no real-time collaboration on encrypted files) and requires key management. Evaluate feasibility.
5. Complete a Transfer Impact Assessment documenting the above analysis

### 6.4 WhatsApp / Meta Assessment

| Factor | Assessment |
|---|---|
| **DPF certification** | Meta Platforms, Inc. is certified under the EU-US Data Privacy Framework. |
| **SCCs** | Meta Ireland's terms include SCCs. |
| **End-to-end encryption** | WhatsApp messages are end-to-end encrypted — Meta cannot read message content. This is a strong supplementary measure. |
| **Metadata collection** | Meta collects metadata (phone numbers, contact lists, timestamps, device information, usage patterns). This metadata is **not** end-to-end encrypted and is processed by Meta for its own purposes. |
| **WhatsApp Business terms** | WhatsApp Business has separate terms that may allow broader data use than consumer WhatsApp. Verify the current terms. |
| **Risk assessment** | **MEDIUM** for scheduling-only use. Message content is encrypted. The metadata (parent phone numbers, timestamps) is personal data but not special-category health data on its own. The risk is that Meta's metadata processing reveals patterns (e.g., frequency of visits to a therapy center) that could indirectly reveal health information. |

**Recommendations for WhatsApp**:
1. Maintain the restriction to scheduling and logistics only — no clinical content via WhatsApp. This is the single most important control.
2. Ensure parents provide explicit consent for WhatsApp communication (Phase 2 consent form #3)
3. Document in the DPIA that WhatsApp metadata is processed by Meta under DPF + SCCs
4. Offer a non-WhatsApp alternative for all parents (phone, email, Proassist portal if available) — parents must have a genuine choice
5. If the DPF is invalidated, WhatsApp use for any patient-related communication becomes legally very risky. Prepare to migrate to an EU-based messaging alternative (e.g., Signal, Threema Work, or a RODO-compliant patient communication platform integrated with Proassist)

### 6.5 Proassist Assessment

Proassist is a Polish company with data hosting in Poland/EU. No cross-border transfer issues apply, provided Proassist does not use sub-processors outside the EU. The DPA must include a sub-processor list, and the center must be notified of any changes to sub-processors.

### 6.6 DPF Fragility Risk

The EU-US Data Privacy Framework faces ongoing legal challenges. The European Data Protection Board (EDPB) and privacy advocacy organizations have raised concerns about the adequacy of US surveillance reforms. A future CJEU ruling could invalidate the DPF (as happened with Safe Harbor in 2015 and Privacy Shield in 2020). The center should:

- Monitor DPF developments (subscribe to UODO newsletters, EDPB news)
- Maintain SCCs as a fallback mechanism (already in place via Google and Meta DPAs)
- Have a migration plan for clinical data to EU-only infrastructure if DPF falls
- Minimize the volume and sensitivity of data processed by US-headquartered providers

---

## 7. Physical Security Compliance

### 7.1 Sanepid Requirements for Healthcare Facilities

A therapy center for children is classified as a healthcare facility (podmiot leczniczy) under Polish law if it performs diagnostic activities (ASD/ADHD diagnosis) or provides therapeutic services by licensed professionals. This triggers Sanepid inspection requirements.

| Requirement | Regulation | Phase 2 Status | Compliance |
|---|---|---|---|
| **Facility registration** | Ustawa o dzialalnosci leczniczej Art. 100 | Not explicitly addressed in Phase 2 security assessment (likely covered by Operations Agent) | **Verify** |
| **Minimum room sizes** | Rozporzadzenie MZ | SI room 30 m2 (compliant), general rooms 15 m2 (compliant — minimum for individual therapy is ~12 m2) | **Compliant** |
| **Handwashing station in/near therapy rooms** | Sanepid hygiene requirements | Not addressed in Phase 2 security assessment | **Verify with facility design** |
| **Adequate ventilation** | Sanepid / building regulations | Not addressed in security assessment; assumed compliant if windows present | **Verify** |
| **Wheelchair accessibility** | Prawo budowlane; Ustawa o rehabilitacji | Phase 2 mentions wheelchair access | **Compliant (assumed)** |
| **Child-accessible restroom** | Sanepid | Phase 2 mentions this | **Compliant (assumed)** |
| **Emergency exit and fire safety** | Fire safety regulations; PSP certificate | Phase 2 mentions fire safety certificate | **Compliant (assumed)** |
| **Waste disposal** | Ustawa o odpadach; medical waste regulations | Not addressed | **Gap** — need medical waste contract if any medical waste generated |
| **Surface materials (cleanable)** | Sanepid hygiene requirements | Not addressed in security assessment | **Verify with facility design** |

### 7.2 Data Protection Physical Security

| Requirement | Source | Phase 2 Control | Compliance |
|---|---|---|---|
| **Physical separation of clinical and public areas** | GDPR Art. 32(1)(b); Sanepid | Facility design separates therapy rooms from reception | **Compliant** |
| **Locked storage for medical records** | Ustawa o prawach pacjenta Art. 24(2); GDPR Art. 32 | Locked filing cabinet, locked diagnostic materials cabinet | **Compliant** |
| **Restricted access to clinical areas** | GDPR Art. 32(1)(b) | Visitor/third-party access policy defined | **Compliant** |
| **Secure document destruction** | GDPR Art. 17; Art. 32 | Cross-cut shredder in admin office | **Compliant** |
| **Screen privacy in patient-accessible areas** | GDPR Art. 25(1) — privacy by design | Screen positioning + privacy filters | **Compliant** |
| **Soundproofing of therapy rooms** | Ustawa o prawach pacjenta (privacy during treatment); GDPR Art. 5(1)(f) | Phase 2 mentions sound-absorbing materials but does not specify soundproofing standard | **Partial** — sound-absorbing materials may not be sufficient. Conversations in therapy rooms must not be audible from the waiting area or corridor. Verify with acoustic assessment or at minimum close-fitting solid-core doors. |
| **Waiting area privacy** | GDPR Art. 5(1)(f) | Phase 2 identifies verbal disclosure risk between parents in waiting area | **Partial** — risk identified but mitigation is limited. Consider staggering appointment times by 5 minutes so families do not overlap in the waiting area, and training reception staff not to call out children's full names. |

### 7.3 Recommendations for Physical Security

1. **Acoustic privacy**: Ensure therapy room doors are solid-core and close-fitting. If walls are thin (common in Polish commercial spaces), consider additional sound insulation. Conversations during therapy — particularly diagnostic interviews discussing behavioral difficulties — must not be audible from outside the room.
2. **Waiting area management**: Stagger appointments to minimize simultaneous waiting. Use a number or first-name-only system for calling patients (not "Kowalski family, room 2 for ASD assessment").
3. **Verify Sanepid requirements with a pre-opening consultation**: The operations team should engage Sanepid early in the fit-out process to identify any facility requirements before construction is complete. Retrofitting is more expensive than building correctly.

---

## 8. Recommendations

### 8.1 Priority 1 — Must Complete Before Opening

| # | Recommendation | Gap Addressed | Estimated Effort |
|---|---|---|---|
| R1 | **Complete Transfer Impact Assessment for Google and Meta** | G4 | 4-8 hours (include in DPIA scope) |
| R2 | **Verify Proassist audit logging capability** — if absent, this is a potential deal-breaker for the PMS | Section 3 | 1-2 hours (vendor inquiry) |
| R3 | **Add custody/parental authority verification to intake procedure** | Section 5.2 | 2-3 hours (procedure design + form update) |
| R4 | **Add mandatory reporting protocol** for suspected child abuse | Section 5.2 | 2-3 hours (policy drafting) |
| R5 | **Expand consent forms**: add CCTV notice, add explicit Art. 9(2)(a) language for coordination model, add plain-language requirement | G1 | 3-4 hours (legal advisor) |
| R6 | **Create Data Retention Schedule** covering all data categories with legal basis and deletion procedures | G3 | 3-4 hours |
| R7 | **Pre-register with UODO electronic notification system** | Section 4.2 | 1 hour |
| R8 | **Install CCTV signage and prepare employee CCTV notification** | G5 | 1-2 hours |
| R9 | **Display patient rights information** in waiting area | G6 | 1-2 hours |
| R10 | **Create Sanepid inspection readiness checklist** and verify all facility requirements | G7 | 3-5 hours |

### 8.2 Priority 2 — Complete Within First Month of Operations

| # | Recommendation | Gap Addressed | Estimated Effort |
|---|---|---|---|
| R11 | **Create Data Subject Request Handling Procedure** with templates and identity verification steps | G2 | 4-6 hours (with legal advisor) |
| R12 | **Implement monthly Google Workspace audit log export** | Section 3.2 | 1 hour setup, 30 min/month ongoing |
| R13 | **Prepare UODO notification template** (pre-filled standing details) | Section 4.2 | 2-3 hours |
| R14 | **Verify DPA processor breach notification timelines** with Proassist and Google | Section 4.2 | 1-2 hours |
| R15 | **Add CCTV to ROPA** as a separate processing activity | G5 | 1 hour |
| R16 | **Assess therapy room acoustic privacy** and remediate if needed | Section 7.2 | 2-4 hours (assessment) + variable cost for remediation |

### 8.3 Priority 3 — Complete Within First 6 Months

| # | Recommendation | Gap Addressed | Estimated Effort |
|---|---|---|---|
| R17 | **Evaluate Google Client-Side Encryption** for most sensitive clinical documents | Section 6.3 | 4-8 hours (feasibility assessment) |
| R18 | **Prepare DPF invalidation contingency plan** (migration of clinical data to EU-only infrastructure) | Section 6.6 | 4-8 hours (plan only; execution if triggered) |
| R19 | **Develop age-appropriate privacy information** for children 10+ | Section 5.2 | 2-3 hours |
| R20 | **First annual RODO compliance review** with external consultant, incorporating all gaps identified in this review | All | 2,000-4,000 PLN (external) |

---

## Appendix: Regulation Reference Key

| Abbreviation | Full Name | Relevance |
|---|---|---|
| **GDPR** | Regulation (EU) 2016/679 (General Data Protection Regulation) | Primary data protection framework |
| **RODO** | Rozporzadzenie o Ochronie Danych Osobowych — Polish implementation of GDPR (Ustawa z dnia 10 maja 2018 r.) | Polish-specific provisions (DPO requirements, UODO authority, penalty framework) |
| **UODO** | Urzad Ochrony Danych Osobowych (Office for Personal Data Protection) | Polish supervisory authority |
| **Ustawa o prawach pacjenta** | Act on Patients' Rights and the Patients' Rights Ombudsman (6 November 2008) | Patient rights, medical documentation, retention periods |
| **Ustawa o dzialalnosci leczniczej** | Act on Medical Activity (15 April 2011) | Healthcare facility registration and operation requirements |
| **Kodeks rodzinny i opiekunczy** | Family and Guardianship Code | Parental authority, custody, child representation |
| **DPF** | EU-US Data Privacy Framework | Current legal basis for EU-US data transfers |
| **SCCs** | Standard Contractual Clauses (Commission Implementing Decision 2021/914) | Contractual mechanism for international data transfers |
| **TIA** | Transfer Impact Assessment | EDPB-recommended assessment for cross-border transfers |
| **Sanepid** | Panstwowa Inspekcja Sanitarna (State Sanitary Inspection) | Healthcare facility hygiene and safety requirements |

---

*This security-compliance alignment review should be cross-referenced with the Legal Advisor's regulatory review and the Operations Agent's facility planning deliverables. It should be updated when the DPIA is completed and whenever the technology stack or data processing activities change.*
