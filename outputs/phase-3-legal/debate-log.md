# Phase 3 Debate Log: Legal & Risk Assessment

**Agents**: Legal Advisor (primary), Domain Expert (supporting), Security Specialist (supporting), Product Lead/Orchestrator (supporting)

---

## Challenge 1: Trader NDA/Confidentiality Clauses — Tortious Interference Risk

**Raised by**: Domain Expert
**Severity**: CRITICAL GAP

**Issue**: 60-70% of prop firms have ToS clauses prohibiting traders from disclosing payout amounts, account performance, and other funded account details. PropVerify's Day Two product explicitly solicits this data. This creates a potential tortious interference claim — firms could argue PropVerify knowingly induces breach of contract.

**Resolution**: Accepted as Material Risk M8. Mitigation: (1) PropVerify ToS explicitly states traders are responsible for compliance with their own firm agreements; (2) anonymous submission option that strips firm-identifying metadata; (3) PropVerify never *requires* contractually prohibited data — it *accepts* voluntarily submitted data; (4) pre-launch legal opinion on tortious interference defense.

**Status**: Incorporated into legal assessment.

---

## Challenge 2: DMCA Weaponization as Primary Harassment Vector

**Raised by**: Domain Expert

**Issue**: Legal assessment treats defamation as the primary legal threat. Industry experience shows DMCA takedowns are faster, cheaper, and more commonly used by prop firms to suppress criticism. PropVerify should expect DMCA takedowns within 30 days of publishing low scores.

**Resolution**: Accepted. DMCA counter-notification process to be drafted pre-launch. DMCA abuse tracking added to transparency report. DMCA response protocol added to legal response framework alongside defamation defense.

**Status**: Incorporated.

---

## Challenge 3: Day One Rule Data Accuracy Liability

**Raised by**: Domain Expert

**Issue**: Legal assessment addresses trust score liability (M1) but not the distinct liability from incorrect rule normalization. If PropVerify incorrectly states a firm's max drawdown is 10% when it's 8%, and a trader relies on this, there's a negligence claim separate from trust score issues.

**Resolution**: Accepted as Material Risk M9. Mitigation: disclaimer on all rule data, human review requirement, correction mechanism for reported errors.

**Status**: Incorporated.

---

## Challenge 4: Evidence File Retention Mismatch

**Raised by**: Security Specialist

**Issue**: Phase 2 monitoring specs allow 90-day retention for evidence files. Legal Advisor requires 30-day deletion for bank statements containing financial PII.

**Resolution**: 30-day requirement accepted. Bank statements deleted within 30 days. Cryptographic hash (SHA-256) stored permanently as audit substitute. Screenshots (lower PII risk) remain at 90 days pending Legal Advisor confirmation.

**Status**: Resolved. Phase 2 monitoring specs to be updated.

---

## Challenge 5: No Automated Breach Detection Pipeline

**Raised by**: Security Specialist

**Issue**: GDPR 72-hour breach notification requires automated detection tooling. Phase 2 architecture has an incident response playbook document but no detection pipeline for data breaches (vs. gaming anomalies).

**Resolution**: Accepted. Breach-specific alerting rules added to compliance roadmap (P1 priority): unauthorized PII access, bulk data reads, credential anomalies, admin access patterns. Pre-drafted notification templates for ICO, EU DPAs, and affected users.

**Status**: Added to compliance roadmap.

---

## Challenge 6: "Indefinite" Data Retention Not GDPR-Compliant

**Raised by**: Security Specialist

**Issue**: Multiple data types in monitoring specs marked for "indefinite" retention. GDPR requires specified, justified retention periods.

**Resolution**: Accepted. All "indefinite" periods to be replaced with specific durations (e.g., "10 years for audit trail integrity under legitimate interest, reviewed annually") with documented lawful basis.

**Status**: Phase 2 specs to be updated.

---

## Emergent Consensus

1. **PropVerify is legally buildable with no showstoppers.** Both identified showstoppers (defamation, GDPR for evidence) have clear resolution paths with known costs.
2. **The legal moat is operational, not structural.** PropVerify's legal position improves with execution (accurate data → stronger truth defense; good data practices → lower GDPR risk; transparent methodology → stronger FTC position).
3. **Trader NDA clauses are a latent landmine.** This risk was invisible until the Domain Expert raised it and directly affects the Day Two product's core value proposition.
