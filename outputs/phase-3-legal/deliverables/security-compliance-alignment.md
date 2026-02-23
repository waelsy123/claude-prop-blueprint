# Security-Compliance Alignment — Phase 2 Architecture vs. Phase 3 Legal Requirements

**Version**: 1.0
**Author**: Security & Fraud Specialist (supporting role, Phase 3)
**Date**: February 2026

---

## 1. GDPR 72-Hour Breach Notification

**Legal requirement** (Legal Assessment S2, M7, C12): GDPR Article 33 mandates notification to the supervisory authority within 72 hours of becoming aware of a personal data breach. Article 34 requires notifying affected individuals if the breach poses a high risk to their rights and freedoms.

**Phase 2 architecture status**: The Phase 2 security assessment specifies centralized logging, encryption at rest (AES-256), and an incident response playbook as a Day One deliverable. However, the playbook is described as "document, no tooling" — meaning there is no automated breach detection pipeline.

**Gaps identified**:

1. **Detection latency**: The Phase 2 monitoring specs (Section 4.2) define an alerting cascade for gaming/integrity anomalies, but there is no equivalent cascade for data breach indicators (unauthorized database access, anomalous data exfiltration patterns, failed auth spikes suggesting credential compromise). Without automated breach detection, the 72-hour clock may not start until long after the breach occurs — which does not satisfy the "becoming aware" standard.

2. **Notification workflow**: No automated notification template, supervisory authority contact list, or data subject communication pipeline is specified.

**Required additions**:

- Add breach-specific alerting rules to the monitoring framework: unauthorized access to PII tables (`users`, `verifications` with evidence files), bulk data reads exceeding normal patterns, admin credential anomalies.
- Implement a documented breach classification matrix (personal data breach vs. operational incident) so the ops team can determine within hours whether the 72-hour GDPR clock applies.
- Pre-draft notification templates for the ICO (UK), lead EU DPA, and affected users.
- Assign a breach response owner (founder or DPO when appointed) with authority to trigger notifications.

**Risk if unaddressed**: MEDIUM-HIGH. A data breach affecting bank statements or identity documents is a "high risk" breach under GDPR Article 34. Failure to notify within 72 hours compounds the regulatory penalty significantly.

---

## 2. Extract-and-Delete Pipeline for Bank Statements

**Legal requirement** (Legal Assessment C18, S2): Extract relevant fields (payout amount, date, firm name) from uploaded bank statements, store the extracted structured data, and delete the original document within 30 days.

**Phase 2 architecture status**: The monitoring specs (Section 5.3) specify evidence file retention of 90 days post-verification. The Legal Advisor requires 30 days.

**Conflict**: The monitoring specs allow 90 days for evidence files; the legal assessment demands 30 days for original bank statements. These must be reconciled.

**Security implications of the 30-day delete requirement**:

1. **Evidence integrity**: Once the original document is deleted, the only record is the extracted structured data. If a fraud investigation later determines the submission was fabricated, the original evidence is gone. Mitigation: compute and store a cryptographic hash (SHA-256) of the original file before deletion. This allows future verification that a specific file was processed, even after deletion.

2. **Audit trail completeness**: The immutable audit log (Phase 2, Section 4) must record: (a) the file hash at upload, (b) the extraction results, (c) the deletion timestamp, and (d) the identity of the automated process that performed the deletion. This preserves the chain of evidence without retaining the PII.

3. **Automated deletion reliability**: Manual deletion processes are unreliable. The pipeline must use automated scheduled deletion with verification (confirm file is deleted, log the deletion, alert on failure). A failed deletion that leaves bank statements sitting for months is a GDPR violation waiting to happen.

**Recommendation**: Adopt the Legal Advisor's 30-day requirement. Update the monitoring specs retention policy for evidence files from 90 days to 30 days for Tier 3 (bank statement) evidence. Tier 2 (screenshots) can remain at 90 days since they contain less sensitive PII, but this should be confirmed with the Legal Advisor. Store file hashes, extraction results, and fraud check outputs permanently as the audit substitute.

---

## 3. Identity Document Handling and Progressive Verification

**Legal requirement** (Legal Assessment C19): Verify identity documents and delete them — do not store ID document images long-term. Store only the verification result (verified: yes/no, verification date, document type).

**Phase 2 architecture status**: The security assessment (Section 6) specifies a 4-tier progressive identity verification system:
- Tier 0: Email only
- Tier 1: Email + phone
- Tier 2: Trading account proof (screenshot or API)
- Tier 3: Government ID + liveness check

The assessment states "do not store identity documents permanently" and recommends verify-and-delete, which aligns with the legal requirement.

**Security implications**:

1. **Re-verification problem**: If the original ID is deleted after verification and a Sybil investigation later needs to confirm an account's identity, re-verification requires the user to re-submit their ID. This creates friction and may not be possible if the account is suspected of fraud (the user will not cooperate). Mitigation: store a one-way hash of the document's unique identifier (e.g., hash of passport number or national ID number) to detect duplicate documents across accounts without retaining the document itself.

2. **Third-party verification dependency**: The legal requirement effectively mandates using a third-party verification provider (Smile Identity, Onfido, etc.) that performs verify-and-delete as part of their service. PropVerify should never receive or store the raw ID image — the verification provider holds it briefly and returns only the result. This shifts data controller/processor liability and reduces PropVerify's breach surface.

3. **Impact on Tier 3 verification weight**: The 4-tier system gives highest weight to Tier 3 (Identity Verified) reviews and evidence. The verify-and-delete approach does not affect this — the verification result is retained, which is sufficient for weighting. No architecture change needed for the scoring system.

**Recommendation**: Mandate third-party verification providers for all Tier 3 identity checks. PropVerify stores only: verification result, verification date, document type, and a salted hash of the document identifier for duplicate detection. The verification provider's data processing agreement must specify deletion timelines consistent with GDPR.

---

## 4. Data Retention Alignment

**Phase 2 monitoring specs retention** vs. **Phase 3 legal requirements**:

| Data Type | Phase 2 Monitoring Spec | Legal Requirement | Aligned? | Action |
|---|---|---|---|---|
| Evidence files (bank statements) | 90 days post-verification | Delete within 30 days | **NO** | Reduce to 30 days |
| Evidence files (screenshots) | 90 days post-verification | Not explicitly specified | Likely OK | Confirm with Legal Advisor; 90 days is defensible for non-financial-PII images |
| Identity documents | Verify and delete (no retention specified) | Verify and delete immediately | YES | No change |
| Payout records | Indefinite (anonymize after 5 years) | GDPR requires defined retention with lawful basis | **NEEDS REVIEW** | "Indefinite" is not GDPR-compliant language. Define a specific retention period with lawful basis (legitimate interest for platform integrity), then anonymize. 5-year anonymization is reasonable if documented. |
| IP geolocation data | 1 year | GDPR data minimization | LIKELY OK | 1 year is defensible for fraud detection purposes |
| Device fingerprint hashes | 1 year | GDPR data minimization | LIKELY OK | 1 year is defensible for Sybil detection |
| Trust score history | Indefinite | N/A (not personal data) | YES | Trust scores are per-firm, not per-user |
| User navigation paths | 90 days | ePrivacy/GDPR | YES | 90 days is proportionate |

**Key gap**: The monitoring specs use "indefinite" for several data types. Under GDPR, data controllers must specify retention periods and justify them. "Indefinite" should be replaced with specific durations and documented lawful basis, even where the practical retention is very long (e.g., "10 years for audit trail integrity under legitimate interest, reviewed annually").

---

## 5. Cross-Schema `monitoring_reader` Role — GDPR Data Minimization

**Phase 2 design** (Monitoring Specs Section 5.1, 3.2): A PostgreSQL role `monitoring_reader` has read-only access to both the `trust` schema and the `b2b` schema. This is the sole permitted cross-schema access, used for monthly B2B payment correlation monitoring.

**GDPR concern**: This role can read B2B customer data (which firms are paying) and trust score data (firm scores). While the output is aggregate statistics (correlation coefficients), the role itself has access to individual firm payment status joined with individual firm scores. Under GDPR Article 5(1)(c) (data minimization), processing must be "adequate, relevant and limited to what is necessary."

**Assessment**: The `monitoring_reader` role is **justified but needs tighter controls**:

1. **Justified**: The correlation monitoring is essential for PropVerify's integrity — detecting B2B payment influence on scores is the single most important trust metric. The Legal Advisor's FTC truthfulness requirement (D6, M2) also depends on being able to demonstrate no correlation. Without cross-schema access, this monitoring is impossible.

2. **Controls needed**:
   - The role must be restricted to an automated process only — no human user should authenticate with this role.
   - The SQL queries permitted by this role should be pre-defined and version-controlled (not ad-hoc query access).
   - The role should have column-level restrictions: it needs `firm_id` and `is_active_subscriber` (boolean) from the B2B schema, and `firm_id` and `score_change_30d` from the trust schema. It does not need payment amounts, contract details, or score component breakdowns.
   - All queries executed by this role must be logged to the immutable audit trail.
   - The output (correlation statistics) should be written to a monitoring-specific schema, not to either the trust or B2B schema.

3. **Residual risk**: LOW with the controls above. The role accesses the minimum data needed for an essential integrity check.

---

## Summary: Top 3 Security-Compliance Concerns

### 1. Evidence File Retention Mismatch (90 days vs. 30 days)
The Phase 2 monitoring specs allow 90-day retention for evidence files; the Legal Advisor requires 30-day deletion for bank statements. This is a direct conflict that must be resolved before Day Two launch. The 30-day requirement should take precedence, with cryptographic hashes and extraction results retained as the audit substitute.

### 2. No Automated Breach Detection Pipeline for GDPR 72-Hour Notification
The Phase 2 architecture has no data-breach-specific detection or notification workflow. The incident response playbook is document-only with no tooling. This creates a real risk of missing the 72-hour GDPR notification window, which would compound regulatory penalties on what is already a high-risk data category (financial PII).

### 3. "Indefinite" Data Retention is Not GDPR-Compliant
Several data types in the monitoring specs are marked for "indefinite" retention. This language is incompatible with GDPR's requirement for defined, justified retention periods. Each data type needs a specific retention period with documented lawful basis, even if the practical duration is long.

---

*End of Security-Compliance Alignment v1.0.*
