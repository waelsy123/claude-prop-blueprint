# Security Assessment: Therapy & Diagnosis Center for Children with Special Needs

*Prepared by: Security Specialist*
*Phase: 2 — Verification & Planning*
*Date: February 2026*

---

## Executive Summary

This center will process some of the most sensitive personal data recognized under European law: health data of children with developmental disabilities. Under RODO (the Polish implementation of GDPR), this data is classified as "special category" under Article 9, and the involvement of minors triggers additional protective requirements. A breach here does not just risk fines — it risks exposing a child's ASD diagnosis, psychiatric evaluations, and behavioral observations to unauthorized parties. The reputational damage alone could close the center.

The good news: for a 3-person startup with cloud-based infrastructure, the attack surface is manageable. The biggest threats are not sophisticated cyberattacks — they are operational failures: a therapist sending a WhatsApp message to the wrong parent, a lost laptop without encryption, an ex-employee whose access was never revoked.

This assessment identifies specific, proportionate controls that must be in place before the center opens, and a phased roadmap for maturing security posture as the center grows. The goal is not ISO 27001 certification — it is a defensible, documented security posture that protects children's data and satisfies UODO (the Polish Data Protection Authority) if they come knocking.

---

## 1. Data Protection Requirements (RODO/GDPR)

### 1.1 Why This Center Is a High-Risk Data Controller

The center triggers multiple high-risk criteria under GDPR:

| Factor | GDPR Reference | Implication |
|---|---|---|
| **Health data** | Article 9(1) — special category | Processing is prohibited unless a specific exception applies (see below) |
| **Children's data** | Recital 38; Article 8 | Children merit specific protection; parental consent required |
| **Vulnerable individuals** | Article 35(3)(b) | Children with disabilities are a vulnerable population — heightens all obligations |
| **Systematic monitoring** | Article 35(3)(a) | Ongoing therapy with session notes and progress tracking constitutes systematic monitoring of behavior and development |
| **Data Processing Impact Assessment** | Article 35(1) | **Mandatory** — the combination of health data + children + systematic monitoring makes a DPIA legally required before processing begins |

### 1.2 Lawful Basis for Processing

The center requires **multiple legal bases** depending on the data type:

| Data Type | Lawful Basis (Art. 6) | Special Category Exception (Art. 9) | Notes |
|---|---|---|---|
| Child's name, DOB, parent contact | Art. 6(1)(b) — contract performance | N/A (not special category) | The therapy agreement is the contract |
| PESEL (national ID number) | Art. 6(1)(c) — legal obligation | N/A | Required for medical documentation under Polish law |
| Diagnostic reports, clinical opinions | Art. 6(1)(c) — legal obligation | Art. 9(2)(h) — healthcare purposes | Polish medical records law mandates creation and retention |
| Session notes, behavioral observations | Art. 6(1)(b) — contract (therapy delivery) | Art. 9(2)(h) — healthcare purposes | Necessary for providing therapy services |
| Treatment plans | Art. 6(1)(b) — contract | Art. 9(2)(h) — healthcare purposes | Integral to service delivery |
| Progress tracking data | Art. 6(1)(f) — legitimate interest | Art. 9(2)(h) — healthcare purposes | Quality of care and outcome measurement |
| WhatsApp communications with parents | Art. 6(1)(f) — legitimate interest | Art. 9(2)(h) where clinical content | See risk analysis in Section 3 |
| Financial/billing records | Art. 6(1)(b) — contract; Art. 6(1)(c) — tax law | N/A | Polish tax law requires retention |
| Marketing data (website analytics) | Art. 6(1)(a) — consent | N/A | Cookie consent required |

### 1.3 Parental Consent Requirements

Under Polish law and GDPR:

- **Children under 16** cannot consent to data processing on their own behalf (Poland set the age at 16 under Article 8(1) GDPR). All consent must come from the **parent or legal guardian** (osoba sprawujaca wladze rodzicielska).
- For health data processing under Art. 9(2)(h), **explicit consent is not technically required** when processing is for healthcare purposes by a professional bound by professional secrecy. However, **the center should still obtain written parental consent** for three reasons:
  1. It builds trust — parents expect to consent to their child's health data being collected.
  2. It creates a documented paper trail if UODO investigates.
  3. It covers data sharing between therapists (cross-specialist coordination), which goes beyond a single therapist's treatment relationship.

**Consent form must specify:**

- What data is collected (list all categories)
- Why (therapy delivery, coordination between specialists, progress tracking, communication)
- Who processes it (named therapists, admin, care coordinator; named data processors: Proassist, Google)
- How long it is retained (20 years per Polish medical records law, or until child turns 30 — whichever is longer)
- Right to access, rectification, erasure (limited by retention obligations), portability, and complaint to UODO
- That consent is freely given and can be withdrawn (though withdrawal does not affect lawfulness of prior processing, and medical records retention obligations still apply)
- **Specific consent for cross-therapist data sharing** — this is the coordination model's legal foundation. Parents must explicitly agree that their child's session notes and treatment plans will be shared among assigned therapists.

**Separated consents required:**

1. Consent for health data processing (therapy and diagnosis) — **required before any data collection**
2. Consent for data sharing between specialists at the center — **required before coordination begins**
3. Consent for WhatsApp communication — **separate, optional** (parent can opt for email/phone only)
4. Consent for progress data to be shared with schools (where applicable) — **separate, per-school**
5. Marketing consent (newsletter, workshop invitations) — **separate, optional**

### 1.4 Data Protection Impact Assessment (DPIA)

A DPIA is **legally mandatory** before the center begins processing. It must:

1. **Describe the processing**: What data, what purposes, what systems, what flows
2. **Assess necessity and proportionality**: Is all collected data necessary? Can the same purpose be achieved with less data?
3. **Identify risks to data subjects**: What could go wrong, and what would the impact be on the children and families?
4. **Document mitigating measures**: What controls reduce each identified risk?
5. **Be reviewed and updated**: At least annually, and whenever processing changes significantly

The DPIA should be completed with input from a legal advisor experienced in Polish healthcare data protection. Budget: 2,000-4,000 PLN if outsourced to a RODO consultant.

### 1.5 Data Protection Officer (DPO)

Under Article 37 GDPR, a DPO is mandatory for organizations whose **core activities** involve processing special category data on a **large scale**. A 3-person therapy center with 60-130 clients is likely below the "large scale" threshold. However:

- **Designate an internal data protection contact** (the founder, initially) who is responsible for RODO compliance, responding to data subject requests, and liaising with UODO.
- **Document the decision not to appoint a formal DPO**, with reasoning (small scale, limited number of data subjects, no systematic large-scale monitoring beyond individual therapeutic relationships).
- **Revisit at 150+ active clients or 8+ staff members** — at that point, a formal DPO designation (internal or external) becomes advisable.

### 1.6 Breach Notification Requirements

Under GDPR Articles 33 and 34, and Polish RODO implementation:

| Requirement | Details |
|---|---|
| **Notification to UODO** | Within **72 hours** of becoming aware of a personal data breach, unless the breach is unlikely to result in a risk to individuals. For children's health data, assume every breach triggers notification. |
| **Notification to affected individuals** | **Without undue delay** when the breach is likely to result in a **high risk** to individuals. For children's health data, most breaches will be high-risk. |
| **Content of UODO notification** | Nature of breach, categories and approximate number of data subjects affected, contact details of data protection contact, likely consequences, measures taken or proposed to address the breach |
| **Method of individual notification** | Direct communication (phone call, email, letter). Not just a notice on the website. |
| **Documentation** | All breaches must be documented in a breach register, regardless of whether they are reported to UODO. The register must include facts, effects, and remedial action. |
| **UODO portal** | Notifications are submitted via the UODO electronic portal (biznes.gov.pl) |

**Penalties for non-compliance:**

- Administrative fines up to 20 million EUR or 4% of annual global turnover (whichever is higher) under Article 83(5) GDPR.
- In practice, UODO has fined Polish healthcare entities 10,000-200,000 PLN for violations involving patient data. Fines for breaches involving children's data would likely be at the higher end of the scale.

---

## 2. Threat Model

### 2.1 Top 10 Threats to Client Data

Ranked by likelihood and impact for a small therapy center. These are not theoretical — they are the incidents that actually happen in small healthcare practices.

| # | Threat | Likelihood | Impact | Risk Level | Description |
|---|---|---|---|---|---|
| **T1** | **WhatsApp message sent to wrong recipient** | HIGH | HIGH | **CRITICAL** | A coordinator sends a session debrief meant for one parent to another parent. The message contains the child's name, diagnosis, and behavioral observations. This is a reportable data breach. |
| **T2** | **Lost or stolen laptop without encryption** | MEDIUM | CRITICAL | **CRITICAL** | A therapist's laptop is stolen from their car. If unencrypted, the thief has access to cached Google Drive files, Proassist session data, saved passwords, and potentially hundreds of children's records. |
| **T3** | **Ex-employee retains system access** | HIGH | HIGH | **CRITICAL** | A therapist leaves the center. Their Proassist login, Google Workspace account, and WhatsApp Business access are not revoked for weeks. They can still read all assigned patients' records. |
| **T4** | **Therapist discusses client in public or with unauthorized person** | MEDIUM | HIGH | **HIGH** | A therapist mentions a client by name at a social gathering, or discusses a case with a colleague who is not assigned to that child. Verbal breaches are still RODO breaches. |
| **T5** | **Weak or shared passwords** | HIGH | MEDIUM | **HIGH** | Staff use simple passwords, reuse them across services, or share a single login. An attacker who compromises one password gains access to patient records. |
| **T6** | **Unauthorized access to physical files** | MEDIUM | MEDIUM | **HIGH** | Diagnostic materials (ADOS-2 results, psychological reports) are left on a desk or in an unlocked cabinet. A parent, visitor, or cleaning staff member sees another child's records. |
| **T7** | **Unencrypted email with clinical content** | MEDIUM | MEDIUM | **HIGH** | A therapist emails a diagnostic report or progress summary to a parent without encryption. The email is intercepted or sent to the wrong address. |
| **T8** | **Google Drive sharing misconfiguration** | MEDIUM | HIGH | **HIGH** | A staff member accidentally shares a child's treatment plan folder with "anyone with the link" instead of restricting to specific users. The link is indexed by search engines or shared inadvertently. |
| **T9** | **Social engineering / phishing** | LOW-MEDIUM | HIGH | **MEDIUM** | A staff member receives a phishing email that appears to come from Proassist or Google, enters their credentials, and an attacker gains access to patient records. |
| **T10** | **Personal device used for work without security** | MEDIUM | MEDIUM | **MEDIUM** | A therapist accesses Proassist or Google Drive from a personal phone or tablet without a screen lock, encryption, or security updates. The device is lost or compromised. |

### 2.2 Threat Scenarios Specific to This Center's Operations

**Scenario A: The WhatsApp Debrief Mishap**

The coordinator copies a session debrief message template, pastes the child's name and observations, and taps send — to the wrong chat. The recipient is another parent who now knows that a specific child at the center has an ASD diagnosis, is struggling with toileting, and had a meltdown during therapy. The affected family is furious. UODO must be notified within 72 hours. The center's reputation takes a serious hit in the parent community.

**Scenario B: The Laptop Left in the Car**

A therapist takes their work laptop home to catch up on session notes. The laptop is stolen from their parked car overnight. The laptop has no disk encryption. The thief (or whoever buys the laptop) can access cached Google Drive documents, browser-saved passwords to Proassist, and the therapist's email. Potentially 30-50 children's records are exposed.

**Scenario C: The Departing Therapist**

A therapist gives notice and leaves on a Friday. On Monday, the admin begins the offboarding process — but the therapist's Proassist account, Google Workspace account, and WhatsApp Business access are not revoked until Wednesday. During that window, the therapist downloads several clients' records, intending to take them to their next practice. This is unauthorized data export.

**Scenario D: The Overheard Conversation**

During the 12:30 coordination slot, two therapists discuss a complex case in the corridor. A parent in the waiting area overhears the child's name and clinical details. The parent happens to know the family. Word spreads in the community.

---

## 3. Technology Security Review

### 3.1 Proassist — Assessment

| Aspect | Assessment | Risk Level | Recommendation |
|---|---|---|---|
| **Cloud hosting** | Proassist is cloud-hosted in Poland/EU. Claims RODO compliance. | LOW | Acceptable — but **verify**: request Proassist's written confirmation of data center location (must be EU), encryption standards (at rest and in transit), and backup procedures. |
| **Data Processing Agreement** | Required under GDPR Art. 28. | MEDIUM if missing | **Must execute a DPA with Proassist before entering any patient data.** Verify the DPA covers: data processing scope, security measures, sub-processor list, breach notification timeline, data return/deletion on contract end. |
| **Access controls** | Proassist supports role-based access. | LOW | Configure per the access control matrix in the technology plan. Verify that therapists can only see assigned patients (not all patients). Test this before entering real data. |
| **Authentication** | Unclear if Proassist supports 2FA natively. | MEDIUM-HIGH | **Verify 2FA availability.** If Proassist does not support 2FA, this is a significant gap. Mitigate with: strong unique passwords (14+ characters), password manager, and IP allowlisting if available. Raise this as a requirement during the vendor evaluation. |
| **Audit logging** | Unknown whether Proassist logs who accessed which patient record and when. | MEDIUM | **Verify audit logging capability.** Under GDPR, you must be able to demonstrate who accessed what data. If Proassist lacks audit logs, document this gap and compensate with manual access reviews. |
| **Data export / portability** | Proassist allows data export. | LOW | Good for GDPR compliance (data portability) and for avoiding vendor lock-in. Verify export format and completeness. |
| **Encryption** | Cloud SaaS — expect TLS in transit. At-rest encryption status unknown. | MEDIUM | **Request written confirmation of encryption at rest.** If data at rest is not encrypted, this is a deficiency for children's health data. |

### 3.2 Google Workspace — Assessment

| Aspect | Assessment | Risk Level | Recommendation |
|---|---|---|---|
| **Data residency** | Google Workspace Business Starter does not guarantee EU data residency by default. EU data residency is available in higher-tier plans. | **HIGH** | **Critical action**: Configure data region to EU. If the Business Starter tier does not support data region selection, **upgrade to Business Standard** (additional cost ~10-15 PLN/user/month) to ensure children's health data stays in the EU. This is not optional for RODO compliance. |
| **Sharing controls** | Google Drive supports granular sharing. But defaults can be permissive. | MEDIUM | **Before any data is stored**: Set organization-wide default to "Restricted" (no sharing outside domain). Disable "anyone with the link" sharing for the clinical shared drive. Only domain-internal sharing permitted for clinical data. |
| **2FA** | Google Workspace supports 2FA. | LOW | **Enforce 2FA for all accounts.** Make this a domain-wide policy — do not allow users to opt out. Use TOTP or security keys, not SMS-based 2FA (SMS is vulnerable to SIM swapping). |
| **DPA** | Google provides a standard Data Processing Amendment. | LOW | **Accept the Google Workspace DPA** (available in Admin Console). This is a click-through but legally binding. Do it before storing any data. |
| **Sensitivity of data stored** | The technology plan stores treatment plans, case conference notes, progress tracking, and diagnostic reports in Google Drive. This is special-category health data. | **HIGH** | Google Drive is adequate for this data **only if**: EU data residency is configured, sharing is restricted, 2FA is enforced, and all devices accessing it are encrypted. If any of these conditions are not met, Google Drive should NOT be used for clinical data. |
| **Google Drive for clinical data — overall** | Usable with proper configuration. | MEDIUM | Acceptable with controls in place. However, recognize that Google Drive was not designed for healthcare data. It lacks healthcare-specific audit trails, consent management, or clinical data classification. The center is accepting this trade-off for cost reasons — document this decision. |

### 3.3 WhatsApp Business — Assessment

| Aspect | Assessment | Risk Level | Recommendation |
|---|---|---|---|
| **End-to-end encryption** | WhatsApp messages are end-to-end encrypted in transit. | LOW | Encryption in transit is adequate. |
| **Data storage** | Messages are stored on the device. WhatsApp backup (to Google Drive or iCloud) may not be encrypted by default. | **HIGH** | **Disable cloud backup of WhatsApp data**, or ensure backup encryption is enabled. Unencrypted WhatsApp backups in Google Drive or iCloud would contain children's clinical data in plain text. |
| **Wrong-recipient risk** | WhatsApp's interface makes it easy to tap the wrong chat. No "recall" feature is reliable. | **CRITICAL** | This is the single highest-probability data breach scenario. Mitigations: (a) Use **WhatsApp labels/groups** to organize parent contacts; (b) Implement a **double-check protocol** — before sending any clinical content, verify the recipient name matches the child's name in the message; (c) **Never copy-paste clinical content between chats**; (d) Use templates that require filling in the child's name, which forces the sender to verify they're in the correct chat. |
| **Data retention** | Messages accumulate on the device indefinitely unless manually deleted. | MEDIUM | Implement a **quarterly purge** of WhatsApp messages older than 6 months. Before deletion, ensure any clinically relevant content has been documented in Proassist. |
| **RODO compliance** | WhatsApp (Meta) processes metadata (contact numbers, timestamps, device info). Meta's DPA covers this, but Meta's data practices have been repeatedly challenged by EU regulators. | MEDIUM | **Obtain separate consent from parents for WhatsApp communication.** Parents must be offered an alternative (phone, email) if they do not consent. Document this in the consent form. |
| **Multi-device access** | WhatsApp Business can be accessed from multiple devices, increasing the number of endpoints where clinical data exists. | MEDIUM | Limit WhatsApp Business access to **one dedicated work phone** (not personal devices). The coordinator and one backup person should be the only users. |
| **Appropriateness for clinical communication** | WhatsApp is appropriate for **logistics** (scheduling, reminders) and **brief debrief summaries**. It is NOT appropriate for sharing diagnostic reports, detailed clinical observations, or sensitive behavioral data. | **HIGH** | **Establish a clear policy**: WhatsApp is for appointment logistics and brief (3-5 sentence) session summaries only. Diagnostic reports, detailed progress reports, and sensitive clinical discussions must go via email (with the report as a password-protected PDF) or in-person delivery. |

### 3.4 Overall Technology Stack Risk Rating

| Component | Data Sensitivity | Security Maturity | Gap Severity | Verdict |
|---|---|---|---|---|
| **Proassist** | Very High | Medium (assumed, needs verification) | Medium | **Acceptable with verification** — execute DPA, confirm encryption, verify access controls |
| **Google Workspace** | Very High (clinical data in Drive) | High (with proper configuration) | Medium-High | **Acceptable only with EU data residency + restricted sharing + enforced 2FA** |
| **WhatsApp Business** | Medium-High (session debrief content) | Low (consumer tool repurposed for clinical use) | High | **Acceptable with strict usage policy, separate consent, and operational controls** |
| **Laptops** | High (cached data, browser sessions) | Variable (depends on configuration) | High if unmanaged | **Must enforce encryption, auto-lock, strong passwords** |

---

## 4. Physical Security

### 4.1 Facility Security Requirements

| Area | Requirement | Priority | Estimated Cost |
|---|---|---|---|
| **Entry control** | Main entrance with electronic lock or intercom. Visitors must be buzzed in during operating hours. After-hours access controlled by key/code given only to staff. | Day 1 | 1,000-3,000 PLN |
| **CCTV** | Camera at main entrance and waiting area only. **No cameras in therapy rooms** (recording children during therapy creates massive additional RODO obligations and is unnecessary). Footage retained for 30 days, then automatically overwritten. | Day 1 | 1,000-2,500 PLN |
| **Alarm system** | Intrusion alarm for after-hours. Connected to a monitoring service or founder's phone. | Day 1 | 500-1,500 PLN + 50-100 PLN/month |
| **Admin office lock** | The admin/staff room must have a lockable door. This room contains file cabinets, laptops, and the printer. | Day 1 | 200-500 PLN |
| **Locked cabinet for diagnostic materials** | ADOS-2 kits, ADI-R materials, and any printed diagnostic reports must be in a locked cabinet within the admin office. Key held by clinical director and admin only. | Day 1 | 500-1,000 PLN |
| **Locked filing cabinet** | Any physical client files (consent forms, printed diagnostic reports) stored in a locked filing cabinet. Key access restricted to clinical director and admin. | Day 1 | 300-800 PLN |

### 4.2 Screen and Document Privacy

| Control | Description |
|---|---|
| **Screen positioning** | Admin/coordinator screens must face away from the waiting area and corridor. No therapy room screen should be visible through a window or open door. |
| **Privacy screen filters** | Install privacy screen filters on all laptops used in areas where parents or visitors might be present (admin desk, reception). Cost: 50-100 PLN per screen. |
| **Clean desk policy** | No client documents left on desks when the room is unattended. This includes printed session notes, diagnostic reports, intake forms, and handwritten notes. |
| **Printer location** | The printer/scanner is in the admin office (staff-only area), not in a shared or parent-accessible space. Print jobs do not queue visibly. |
| **Paper shredding** | Cross-cut shredder in the admin office. All paper containing client information is shredded, not placed in general waste. Cost: 200-400 PLN. |
| **Whiteboard/board rules** | No client names or clinical information on whiteboards or notice boards visible to parents or visitors. The "Who is here today" board in the waiting area shows therapist names only, not child names. |

### 4.3 Visitor and Third-Party Access

| Scenario | Policy |
|---|---|
| **Parents in waiting area** | Parents remain in the waiting area unless invited into a therapy room for a consultation or to observe a session (with therapist's consent). Parents do not enter the admin office. |
| **Cleaning staff** | Cleaning occurs after center hours (18:00+). Cleaning staff do not have access to locked cabinets or filing cabinets. Admin office is locked during cleaning unless admin is present. Cleaning contract includes a confidentiality clause. |
| **Maintenance/repair workers** | Accompanied by a staff member at all times when in therapy rooms or admin office. Do not leave workers unattended near client records or unlocked devices. |
| **Other children/siblings** | Children not receiving therapy remain in the waiting area with their parent. They do not enter therapy rooms where another child is in session. |

---

## 5. Staff Security Practices

### 5.1 Pre-Opening Security Training

Every staff member (clinical and administrative) must complete security training before the center opens. This is not optional and should be documented (date, attendees, topics covered, signed acknowledgment).

**Training must cover:**

| Topic | Content | Duration |
|---|---|---|
| **RODO fundamentals** | What personal data is; what special-category data is; why children's health data has heightened protection; what a data breach is; what happens if there is one. | 30 min |
| **Center-specific data handling** | What data the center collects; where it is stored; who can access what; the access control matrix. | 20 min |
| **Password and account security** | Why strong unique passwords matter; how to use a password manager (recommend Bitwarden — free tier, adequate); never share credentials; recognize phishing emails. | 20 min |
| **Device security** | Laptop encryption (verify it is enabled); auto-lock after 5 minutes; never leave a device unlocked and unattended; do not access clinical systems from personal devices without approval. | 15 min |
| **WhatsApp and communication security** | Double-check recipients before sending clinical content; what can and cannot be sent via WhatsApp; never send diagnostic reports via WhatsApp; never use personal WhatsApp for client communication. | 15 min |
| **Physical security** | Clean desk policy; locked cabinets; screen privacy; do not discuss clients in public areas; do not discuss clients with uninvolved staff. | 15 min |
| **What to do if something goes wrong** | How to report a suspected breach; who to contact (clinical director); do not try to cover up an incident — immediate reporting reduces harm and is legally required. | 10 min |
| **Confidentiality beyond the center** | Do not discuss clients by name outside the center. Do not post about work on social media in ways that could identify clients (even indirectly — "today I worked with the sweetest kid with ASD" in a small community can be identifying). Do not photograph children. | 15 min |

**Total training time: ~2.5 hours.** Can be delivered in a single session during the pre-opening week.

### 5.2 Policies Required Before Opening

| Policy | Content Summary | Format |
|---|---|---|
| **Acceptable Use Policy** | Rules for using center technology: what is permitted, what is prohibited, monitoring rights of the employer. | 1-2 pages, signed by each employee |
| **Password Policy** | Minimum 14 characters; unique per service; password manager required; no sharing; change if compromise suspected. | Part of Acceptable Use Policy |
| **Device Security Policy** | All devices used for work must have full-disk encryption, auto-lock (5 min), current OS updates, antivirus (built-in Windows Defender or macOS Gatekeeper is sufficient). Personal devices require explicit approval and must meet the same standards. | 1 page, signed |
| **Confidentiality Agreement** | All staff (including B2B contractors, cleaning staff, and part-time workers) sign a confidentiality agreement covering client data, clinical observations, and business information. This is separate from the employment contract. | 1 page, signed |
| **Social Media Policy** | Do not post identifiable information about clients. Do not photograph children at the center (even with parent consent, unless for explicitly agreed clinical documentation). Do not identify the center's clients or describe cases in ways that could be traced. | 1 page |
| **BYOD Policy (Bring Your Own Device)** | If therapists access Proassist or Google Drive from personal phones: device must have screen lock, encryption, current OS, and remote wipe capability. Otherwise, personal devices are not permitted for clinical data access. | Part of Device Security Policy |
| **Data Breach Response Policy** | Procedure for reporting, containing, investigating, notifying UODO, and notifying affected individuals. See Section 6. | 2-3 pages |
| **Access Revocation Procedure** | When an employee departs, all access must be revoked within 24 hours. Checklist provided. See Section 5.4. | 1 page checklist |

### 5.3 Ongoing Security Practices

| Practice | Frequency | Responsible |
|---|---|---|
| **Access review** | Quarterly. Review who has access to Proassist, Google Workspace, and WhatsApp Business. Remove any unnecessary access. Verify that therapists only have access to their assigned patients. | Clinical Director (or designated data protection contact) |
| **Password rotation** | Not required if strong unique passwords are used with a password manager. Only rotate if a compromise is suspected. | Each staff member |
| **Security awareness refresher** | Annually. 1-hour session covering any new threats, reviewing incidents from the past year, reinforcing policies. | Clinical Director |
| **OS and software updates** | Monthly. Ensure all laptops have current OS updates and browser updates installed. Enable automatic updates where possible. | Admin (with checklist) |
| **Physical security check** | Monthly. Verify cabinet locks work, shredder is functional, screen filters are in place, alarm system is tested. | Admin |

### 5.4 Employee Departure Access Revocation Checklist

When any staff member departs (whether resignation, end of B2B contract, or termination):

```
DEPARTURE ACCESS REVOCATION CHECKLIST
Employee/Contractor: ________________
Last Day: ________________
Completed by: ________________

[ ] Proassist account deactivated (not just password changed — deactivated)
[ ] Google Workspace account suspended, then deleted after data review
[ ] Email forwarding set up for incoming messages (temporary, 30 days)
[ ] Google Drive files reviewed — reassign ownership of client documents
[ ] WhatsApp Business access removed (if applicable)
[ ] Physical keys / access cards / alarm codes returned
[ ] Center Wi-Fi password changed (if shared password model — should be individual)
[ ] Confirm no patient data on personal devices (written attestation from departing staff)
[ ] Confidentiality agreement reminder: obligations survive departure
[ ] All of the above completed within 24 HOURS of last working day

Signed: ________________ Date: ________________
```

This checklist must be completed by the admin and countersigned by the clinical director. **Failure to revoke access promptly is the third most likely cause of a data breach** at this center.

---

## 6. Incident Response

### 6.1 What Constitutes a Data Breach in This Context

Under GDPR, a "personal data breach" is any breach of security leading to the accidental or unlawful destruction, loss, alteration, unauthorized disclosure of, or access to, personal data.

**Examples specific to this center:**

| Incident | Is It a Breach? | Severity | Reportable to UODO? |
|---|---|---|---|
| WhatsApp message about a child's session sent to wrong parent | **Yes** — unauthorized disclosure of health data | High | **Yes** — children's health data disclosed to unauthorized recipient |
| Laptop stolen from therapist's car (encrypted) | **Yes** — loss of data | Medium | **Possibly not** — if encryption is verified strong and the device was locked, the risk to individuals may be low. Document the assessment. |
| Laptop stolen from therapist's car (unencrypted) | **Yes** — unauthorized access highly likely | Critical | **Yes** — children's health data accessible to unauthorized parties |
| Therapist discusses a client by name at a dinner party | **Yes** — unauthorized verbal disclosure | Medium | **Depends on scope** — if a single incident with limited audience, document internally. If systematic pattern, UODO notification may be required. |
| Ex-employee accesses patient records after departure | **Yes** — unauthorized access | High | **Yes** — access by unauthorized person to health data |
| Google Drive folder shared with "anyone with link" | **Yes** — potential unauthorized access | High | **Yes, if accessed** — if no evidence of external access, document as a near-miss and correct immediately |
| Parent sees another child's name on a screen in reception | **Yes** — unauthorized disclosure | Low-Medium | **Document internally.** Notification likely not required if limited to a name (no health data visible). Correct the screen positioning. |
| Therapist's personal phone (with Proassist access) is lost, no screen lock | **Yes** — unauthorized access likely | High | **Yes** — clinical data accessible |
| Cleaning staff finds a printed diagnostic report left on a desk | **Yes** — unauthorized access to health data | Medium | **Document internally.** If cleaning staff confidentiality agreement is in place and report is retrieved, UODO notification may not be required. Still a policy failure. |
| Phishing attack compromises a Google Workspace account | **Yes** — unauthorized access | Critical | **Yes** — full access to clinical files, emails, and patient data |

### 6.2 Incident Response Procedure

```
PHASE 1: DETECTION AND CONTAINMENT (0-4 hours)

1. Staff member who discovers or suspects a breach IMMEDIATELY reports to
   the Clinical Director (data protection contact).
   - Do NOT try to fix it yourself first.
   - Do NOT try to hide it.
   - Do NOT discuss it with others beyond what is needed for containment.

2. Clinical Director assesses the incident:
   - What happened?
   - What data was affected? (type, volume, whose data)
   - Is the breach ongoing? (e.g., active unauthorized access)
   - Can it be contained immediately?

3. Contain the breach:
   - Lost/stolen device: Remote wipe if possible. Change all passwords
     the device had access to.
   - Wrong-recipient message: Ask recipient to delete. Document.
   - Unauthorized access: Revoke access immediately. Change passwords.
   - Compromised account: Suspend account. Reset password. Review activity logs.

PHASE 2: ASSESSMENT (4-24 hours)

4. Clinical Director documents:
   - Nature and scope of breach
   - Categories and approximate number of data subjects affected
   - Likely consequences for affected individuals
   - Measures already taken to contain and mitigate

5. Risk assessment:
   - Is this likely to result in a risk to individuals? (Almost always yes
     for children's health data)
   - Is this likely to result in a HIGH risk to individuals?
     (If clinical details were disclosed — yes.)

PHASE 3: NOTIFICATION (24-72 hours)

6. If risk to individuals exists:
   → Notify UODO within 72 hours via the UODO portal (uodo.gov.pl)
   → Required content: nature of breach, data protection contact details,
     likely consequences, measures taken

7. If HIGH risk to individuals exists:
   → Notify affected individuals WITHOUT UNDUE DELAY
   → Notification should be clear and plain language:
     - What happened
     - What data was involved
     - What the center has done about it
     - What the individuals can do to protect themselves
     - Contact details for questions
   → For this center: phone call to affected parents is the appropriate
     method (not email, not WhatsApp — a phone call demonstrates seriousness)

PHASE 4: REMEDIATION AND REVIEW (1-4 weeks)

8. Investigate root cause:
   - Was this a policy failure? (e.g., no encryption on laptop)
   - Was this a human error? (e.g., wrong recipient on WhatsApp)
   - Was this a system failure? (e.g., access controls misconfigured)

9. Implement corrective measures:
   - Fix the immediate vulnerability
   - Update policies/procedures if needed
   - Retrain staff if needed

10. Document everything in the breach register:
    - Date of breach
    - Date of discovery
    - Description
    - Data affected
    - Individuals affected
    - Risk assessment
    - Containment actions
    - Notifications sent (UODO, individuals)
    - Root cause
    - Corrective measures
    - Lessons learned
```

### 6.3 Breach Register

Maintain a **breach register** (can be a simple spreadsheet stored in Google Drive, access restricted to the clinical director and admin). Every security incident — whether or not it is reported to UODO — must be logged. This register is the primary evidence of GDPR compliance if UODO audits the center.

---

## 7. Security Roadmap

### 7.1 Day 1 Essentials (Before Opening)

These are non-negotiable. The center **must not open** without these in place.

| # | Action | Owner | Status |
|---|---|---|---|
| 1 | **DPIA completed and documented** | Founder + legal advisor | Required |
| 2 | **DPA executed with Proassist** | Founder | Required |
| 3 | **Google Workspace DPA accepted** in Admin Console | Admin | Required |
| 4 | **Google Workspace data region set to EU** (upgrade plan tier if needed) | Admin | Required |
| 5 | **2FA enforced** on all Google Workspace accounts | Admin | Required |
| 6 | **2FA enabled** on Proassist (or verify it is not available and document compensating controls) | Admin | Required |
| 7 | **All laptops** have full-disk encryption enabled (FileVault on macOS, BitLocker on Windows) and verified | Admin | Required |
| 8 | **All laptops** set to auto-lock after 5 minutes of inactivity | Admin | Required |
| 9 | **Google Drive sharing defaults** set to "Restricted" (no external sharing, no "anyone with link") | Admin | Required |
| 10 | **Parental consent forms** drafted, reviewed by legal advisor, and printed | Founder + legal advisor | Required |
| 11 | **Confidentiality agreements** signed by all staff (including cleaning staff) | Admin | Required |
| 12 | **Staff security training** completed and documented (attendance register signed) | Founder | Required |
| 13 | **Breach response procedure** documented and all staff aware of reporting chain | Founder | Required |
| 14 | **Breach register** created (spreadsheet) | Admin | Required |
| 15 | **Physical security**: locked cabinet for diagnostic materials, locked filing cabinet for paper files, shredder purchased | Admin | Required |
| 16 | **Screen privacy**: admin screens positioned away from public areas; privacy filters installed | Admin | Required |
| 17 | **WhatsApp Business usage policy** documented and communicated to all staff | Founder | Required |
| 18 | **Password manager** deployed to all staff (recommend Bitwarden free tier) | Admin | Required |
| 19 | **Access control matrix** implemented in Proassist and Google Workspace | Admin + Founder | Required |
| 20 | **Record of Processing Activities (ROPA)** created per Art. 30 GDPR | Founder | Required |

### 7.2 Month 1-3 (Stabilize)

| # | Action | Owner |
|---|---|---|
| 21 | Verify Proassist access controls are working correctly (test with therapist accounts) | Admin |
| 22 | Conduct first quarterly access review | Founder |
| 23 | Test incident response procedure with a tabletop exercise (simulated wrong-recipient WhatsApp scenario) | Founder + all staff |
| 24 | Review and address any near-miss incidents from the first month | Founder |
| 25 | Confirm WhatsApp backup settings on the center's phone (disable unencrypted cloud backup) | Admin |

### 7.3 Month 3-6 (Extend)

| # | Action | Owner |
|---|---|---|
| 26 | Onboard psychologist and psychiatrist with security training and signed confidentiality agreements before they access any data | Founder |
| 27 | Review and update DPIA to reflect expanded services (diagnostic pathway, more staff, more data flows) | Founder |
| 28 | Evaluate whether Proassist audit logs are sufficient; if not, implement a manual access log for sensitive operations | Founder |
| 29 | Establish employee departure access revocation procedure and test it | Admin |
| 30 | Second quarterly access review | Founder |

### 7.4 Month 6-12 (Mature)

| # | Action | Owner |
|---|---|---|
| 31 | Annual RODO compliance review (recommend engaging external RODO consultant for an independent assessment — budget 2,000-4,000 PLN) | Founder + external consultant |
| 32 | Annual security awareness refresher training for all staff | Founder |
| 33 | Review data retention compliance: are WhatsApp messages being purged? Are any records past retention? | Admin |
| 34 | Evaluate whether a formal DPO designation is needed (based on growth) | Founder |
| 35 | Review physical security measures: are locks maintained, shredder functional, alarm tested? | Admin |
| 36 | Review and update all security policies based on Year 1 experience | Founder |
| 37 | Document all security incidents from Year 1 and identify patterns | Founder |

### 7.5 Year 2+ (Scale)

| Trigger | Action |
|---|---|
| 8+ staff members | Designate a formal DPO (internal or external — external DPO-as-a-service costs 500-1,500 PLN/month) |
| 150+ active clients | Review whether Google Workspace is still adequate for clinical data, or if a dedicated clinical data platform is warranted |
| Second location planned | Full security architecture review; ensure policies and controls replicate to new site |
| B2B school partnerships handling student data | Separate DPA with each school; verify the center's role (controller vs. processor) for school-referred data |

---

## 8. Compliance Cost Summary

| Item | Cost (PLN) | When | Recurring? |
|---|---|---|---|
| DPIA preparation (with legal advisor) | 2,000-4,000 | Before opening | No (update annually, lower cost) |
| Consent form and policy drafting (legal) | 1,000-2,000 | Before opening | No |
| Google Workspace upgrade for EU data residency (if needed) | +400-900/year | Before opening | Annual |
| Password manager (Bitwarden free) | 0 | Before opening | No |
| Privacy screen filters (2-3 laptops) | 150-300 | Before opening | Replace as needed |
| Locked cabinets (diagnostic + filing) | 800-1,800 | Before opening | No |
| Cross-cut shredder | 200-400 | Before opening | No |
| Entry control system (electronic lock or intercom) | 1,000-3,000 | Before opening | No |
| CCTV (entrance camera) | 1,000-2,500 | Before opening | No |
| Alarm system | 500-1,500 + 50-100/month | Before opening | Monthly |
| Staff security training (founder's time) | 0 (internal) | Before opening | Annual refresh |
| Annual RODO compliance review (external consultant) | 2,000-4,000 | Year 1 | Annual |
| **Total pre-opening security costs** | **~6,650-15,500** | | |
| **Annual recurring security costs** | **~3,000-6,000** | | |

These costs are proportionate for a small healthcare practice processing children's data. The pre-opening costs overlap significantly with items already budgeted in the technology plan and operations plan (hardware, facility setup). The incremental security-specific cost is approximately 3,000-7,000 PLN pre-opening and 2,500-5,000 PLN annually.

---

## 9. Key Recommendations Summary

### Highest Priority (Address Immediately)

1. **WhatsApp is the biggest breach risk.** Implement the double-check protocol before sending any clinical content. Consider creating a template-based workflow where the coordinator fills in a template in Proassist first, reviews it, then copies to WhatsApp — this adds a verification step.

2. **Laptop encryption is non-negotiable.** Verify FileVault/BitLocker is enabled on every device before any patient data touches it. An unencrypted stolen laptop is the difference between "security incident, no notification required" and "reportable breach, 72-hour UODO notification, parent notification, reputational damage."

3. **Access revocation on departure must be same-day.** The window between "therapist leaves" and "access revoked" is a high-risk period. Use the checklist. Make it the admin's first task on the departing employee's last day.

### Important but Manageable

4. **Google Drive sharing configuration** must be locked down before any clinical data is stored. One misconfigured sharing link could expose a child's entire treatment file.

5. **Separate consent for cross-therapist data sharing** is legally prudent and builds parent trust. The coordination model depends on therapists sharing clinical observations — parents must explicitly agree to this.

6. **Physical security basics** (locked cabinets, screen privacy, clean desk policy) prevent the low-tech breaches that are embarrassing and avoidable.

### Monitor and Mature

7. **Annual RODO review** with an external consultant provides an independent check and demonstrates good faith to UODO.

8. **Security training refresh** keeps awareness current as staff turn over and threats evolve.

9. **Proassist security verification** (encryption at rest, audit logging, 2FA) should be completed during the vendor evaluation phase — before signing the 12-month contract.

---

*This security assessment should be reviewed by the Legal Advisor for alignment with Polish healthcare law specifics and by the Systems Architect for technical feasibility of recommended controls. It should be updated whenever the technology stack, staffing model, or data processing activities change significantly.*
