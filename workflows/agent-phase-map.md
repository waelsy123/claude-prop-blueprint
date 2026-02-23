# Agent Phase Map

Quick reference for the orchestrator: which agents to spawn per phase, what they produce, and who challenges whom.

---

## Phase 1: Vision & Problem Framing

### Primary Agents
| Agent | Deliverable | File Path |
|-------|-------------|-----------|
| **Orchestrator (Product Lead)** | Problem statement, value proposition, assumption register | `outputs/phase-1-vision/deliverables/problem-and-value-prop.md` |
| **Domain Expert** | Industry validation, competitive landscape, market reality | `outputs/phase-1-vision/deliverables/domain-analysis.md` |

### Supporting Agents
| Agent | Deliverable | File Path |
|-------|-------------|-----------|
| **Data Analyst** | Market sizing (TAM/SAM/SOM), benchmark metrics | `outputs/phase-1-vision/deliverables/market-sizing.md` |
| **UX Designer** | User personas, current journey mapping | `outputs/phase-1-vision/deliverables/user-personas.md` |
| **Operations Specialist** | Feasibility assessment (physical vs. online vs. hybrid) | `outputs/phase-1-vision/deliverables/feasibility-assessment.md` |

### Challenge Pairings
| Challenger | Reviews | Focus |
|-----------|---------|-------|
| Domain Expert | Product Lead's problem statement & value prop | Is the problem real? Is the value prop credible? |
| Product Lead | Domain Expert's competitive analysis | Are the differentiators meaningful? Any blind spots? |
| Operations Specialist | Product Lead and Domain Expert | Is this operationally feasible? What are the real constraints? |
| Data Analyst | Both Product Lead and Domain Expert's market claims | Are the numbers grounded? What's the methodology? |
| UX Designer | Product Lead's target audience definition | Are the personas realistic? What's the actual user journey? |

---

## Phase 2: Design & Operations Planning

### Primary Agents
| Agent | Deliverable | File Path |
|-------|-------------|-----------|
| **Operations Specialist** | Operations plan (facility, staffing, workflows, capacity) | `outputs/phase-2-verification/deliverables/operations-plan.md` |
| **Finance Specialist** | Financial model, entity structure, funding strategy | `outputs/phase-2-verification/deliverables/financial-plan.md` |
| **Systems Architect** | Technology stack (if applicable: booking, telehealth, practice management) | `outputs/phase-2-verification/deliverables/technology-plan.md` |

### Supporting Agents
| Agent | Deliverable | File Path |
|-------|-------------|-----------|
| **Domain Expert** | Design validation against industry norms | `outputs/phase-2-verification/deliverables/domain-validation.md` |
| **Data Analyst** | Monitoring metrics, KPIs, data requirements | `outputs/phase-2-verification/deliverables/monitoring-specs.md` |
| **Security Specialist** | Data protection assessment (client health data, children's data) | `outputs/phase-2-verification/deliverables/security-assessment.md` |
| **Incentive Designer** | Referral mechanics, loyalty programs, partnership incentives | `outputs/phase-2-verification/deliverables/incentive-design.md` |

### Challenge Pairings
| Challenger | Reviews | Focus |
|-----------|---------|-------|
| Finance Specialist | Operations plan | Do the operational costs support a viable financial model? |
| Operations Specialist | Financial plan | Are the cost assumptions realistic? Is the timeline feasible? |
| Security Specialist | All deliverables | How is sensitive health and children's data protected? |
| Domain Expert | All primary deliverables | Does this match how therapy centers actually operate? |
| Data Analyst | All deliverables | Are the designs measurable? What monitoring gaps exist? |

---

## Phase 3: Legal & Risk Assessment

### Primary Agents
| Agent | Deliverable | File Path |
|-------|-------------|-----------|
| **Legal Advisor** | Regulatory mapping, risk classification, compliance roadmap, corporate structure | `outputs/phase-3-legal/deliverables/legal-analysis.md` |

### Supporting Agents
| Agent | Deliverable | File Path |
|-------|-------------|-----------|
| **Security Specialist** | Security-compliance alignment review (health data, RODO/GDPR, children's data) | `outputs/phase-3-legal/deliverables/security-compliance.md` |
| **Domain Expert** | Industry regulatory precedents | `outputs/phase-3-legal/deliverables/regulatory-precedents.md` |
| **Finance Specialist** | Entity structure tax/financial implications | `outputs/phase-3-legal/deliverables/entity-financial-analysis.md` |
| **Operations Specialist** | Licensing and facility compliance requirements | `outputs/phase-3-legal/deliverables/licensing-requirements.md` |

### Challenge Pairings
| Challenger | Reviews | Focus |
|-----------|---------|-------|
| Security Specialist | Legal analysis | Do proposed compliance controls protect sensitive data? |
| Domain Expert | Legal analysis | Are there industry precedents the legal analysis missed? |
| Finance Specialist | Legal analysis (entity structure) | Do the legal recommendations work financially? |
| Operations Specialist | Legal analysis (licensing) | Are the operational compliance requirements complete? |
| Product Lead (Orchestrator) | Legal analysis | What's the product impact? Are compliance costs realistic? |

---

## Phase 4: Growth & Adoption Strategy

### Primary Agents
| Agent | Deliverable | File Path |
|-------|-------------|-----------|
| **Growth Lead** | Channel strategy, partnership plan, GTM sequence, referral strategy | `outputs/phase-4-growth/deliverables/growth-strategy.md` |
| **UX Designer** | Client onboarding flow, service experience design | `outputs/phase-4-growth/deliverables/experience-design.md` |

### Supporting Agents
| Agent | Deliverable | File Path |
|-------|-------------|-----------|
| **Domain Expert** | Channel validation, partnership feasibility | `outputs/phase-4-growth/deliverables/channel-validation.md` |
| **Operations Specialist** | Capacity alignment with growth projections | `outputs/phase-4-growth/deliverables/capacity-alignment.md` |
| **Finance Specialist** | Growth budget and ROI analysis | `outputs/phase-4-growth/deliverables/growth-economics.md` |
| **Data Analyst** | Growth metrics framework, experiment designs | `outputs/phase-4-growth/deliverables/growth-metrics.md` |
| **Legal Advisor** | Marketing compliance review | `outputs/phase-4-growth/deliverables/marketing-compliance.md` |

### Challenge Pairings
| Challenger | Reviews | Focus |
|-----------|---------|-------|
| Domain Expert | Growth strategy AND experience design | Do these tactics match how parents and schools actually find services? |
| Operations Specialist | Growth strategy | Can the operation scale to meet the projected demand? |
| Finance Specialist | Growth strategy | Is the growth spending justified by the returns? |
| Legal Advisor | Growth strategy (marketing section) | Are marketing claims compliant? |
| Data Analyst | All deliverables | Are success metrics well-defined? Are experiments valid? |
| Growth Lead | Experience design | Does the UX support acquisition and retention goals? |

---

## Phase 5: Final Blueprint Consolidation

### Primary Agent
| Agent | Deliverable | File Path |
|-------|-------------|-----------|
| **Orchestrator (Product Lead)** | Final blueprint, executive summary, assumption register | `outputs/phase-5-final/blueprint.md`, `outputs/phase-5-final/executive-summary.md`, `outputs/phase-5-final/assumptions.md` |

### Cross-Review (All Agents — Brief Spawn)
| Agent | Reviews | Focus |
|-------|---------|-------|
| **Operations Specialist** | Operations and facility sections | Operational feasibility |
| **Finance Specialist** | Financial model and projections | Financial accuracy |
| **Systems Architect** | Technology sections (if applicable) | Technical accuracy |
| **Security Specialist** | Data protection and risk sections | Security completeness |
| **Legal Advisor** | Legal and compliance sections | Regulatory accuracy |
| **Domain Expert** | Market and industry sections | Industry accuracy |
| **Growth Lead** | Go-to-market sections | Strategy coherence |
| **Incentive Designer** | Incentive and partnership sections | Mechanism integrity |
| **UX Designer** | Service experience sections | UX accuracy |
| **Data Analyst** | Metrics and measurement sections | Metric definitions |

Each reviewer confirms accuracy or flags specific issues for the orchestrator to resolve.
