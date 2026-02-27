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

### Challenge Pairings
| Challenger | Reviews | Focus |
|-----------|---------|-------|
| Domain Expert | Product Lead's problem statement & value prop | Is the problem real? Is the value prop credible? |
| Product Lead | Domain Expert's competitive analysis | Are the differentiators meaningful? Any blind spots? |
| Data Analyst | Both Product Lead and Domain Expert's market claims | Are the numbers grounded? What's the methodology? |
| UX Designer | Product Lead's target audience definition | Are the personas realistic? What's the actual user journey? |

---

## Phase 2: Verification & Incentive Design

### Primary Agents
| Agent | Deliverable | File Path |
|-------|-------------|-----------|
| **Systems Architect** | Technical architecture, ADRs, data model | `outputs/phase-2-verification/deliverables/architecture.md` |
| **Incentive Designer** | Mechanism design, economy model, gaming analysis | `outputs/phase-2-verification/deliverables/incentive-design.md` |
| **Security Specialist** | Threat model, fraud scenarios, security roadmap | `outputs/phase-2-verification/deliverables/security-assessment.md` |

### Supporting Agents
| Agent | Deliverable | File Path |
|-------|-------------|-----------|
| **Domain Expert** | Design validation against industry norms | `outputs/phase-2-verification/deliverables/domain-validation.md` |
| **Data Analyst** | Monitoring metrics, data requirements | `outputs/phase-2-verification/deliverables/monitoring-specs.md` |

### Challenge Pairings
| Challenger | Reviews | Focus |
|-----------|---------|-------|
| Security Specialist | Architecture AND incentive design | What are the attack surfaces? How can mechanisms be gamed? |
| Domain Expert | All three primary deliverables | Does this match industry reality? What would traders reject? |
| Incentive Designer | Architecture | Are there incentive implications of architectural choices? |
| Systems Architect | Incentive design | Is this technically implementable? What are the edge cases? |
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
| **Security Specialist** | Security-compliance alignment review | `outputs/phase-3-legal/deliverables/security-compliance.md` |
| **Domain Expert** | Industry regulatory precedents | `outputs/phase-3-legal/deliverables/regulatory-precedents.md` |
| **Incentive Designer** | Token/incentive regulatory impact assessment | `outputs/phase-3-legal/deliverables/incentive-regulatory.md` |

### Challenge Pairings
| Challenger | Reviews | Focus |
|-----------|---------|-------|
| Security Specialist | Legal analysis | Do proposed compliance controls align with security architecture? |
| Domain Expert | Legal analysis | Are there industry precedents the legal analysis missed? |
| Incentive Designer | Legal analysis (token section) | Would regulatory constraints break the incentive mechanisms? |
| Product Lead (Orchestrator) | Legal analysis | What's the product impact? Are compliance costs realistic? |

---

## Phase 4: Growth & Adoption Strategy

### Primary Agents
| Agent | Deliverable | File Path |
|-------|-------------|-----------|
| **Growth Lead** | Channel strategy, community plan, GTM sequence, trust roadmap | `outputs/phase-4-growth/deliverables/growth-strategy.md` |
| **UX Designer** | Onboarding flow, activation design, wireframes | `outputs/phase-4-growth/deliverables/onboarding-design.md` |

### Supporting Agents
| Agent | Deliverable | File Path |
|-------|-------------|-----------|
| **Domain Expert** | Channel validation, community dynamics review | `outputs/phase-4-growth/deliverables/community-validation.md` |
| **Incentive Designer** | Referral mechanics, engagement loops | `outputs/phase-4-growth/deliverables/referral-mechanics.md` |
| **Data Analyst** | Growth metrics framework, experiment designs | `outputs/phase-4-growth/deliverables/growth-metrics.md` |
| **Legal Advisor** | Marketing compliance review | `outputs/phase-4-growth/deliverables/marketing-compliance.md` |

### Challenge Pairings
| Challenger | Reviews | Focus |
|-----------|---------|-------|
| Domain Expert | Growth strategy AND onboarding | Do these tactics match real trader community behavior? |
| Incentive Designer | Growth strategy (referral section) | Are referral mechanics gaming-resistant? |
| Legal Advisor | Growth strategy (marketing section) | Are marketing claims compliant? |
| Data Analyst | All deliverables | Are success metrics well-defined? Are experiments valid? |
| Growth Lead | Onboarding design | Does the UX support acquisition and activation goals? |

---

## Phase 5: Final Blueprint Consolidation

### Primary Agent
| Agent | Deliverable | File Path |
|-------|-------------|-----------|
| **Orchestrator (Product Lead)** | Final blueprint, executive summary, assumption register | `outputs/phase-5-final/blueprint.md`, `outputs/phase-5-final/executive-summary.md`, `outputs/phase-5-final/assumptions.md` |

### Cross-Review (All Agents — Brief Spawn)
| Agent | Reviews | Focus |
|-------|---------|-------|
| **Systems Architect** | Technical architecture section | Accuracy, no oversimplifications |
| **Security Specialist** | Security and risk sections | Threat model completeness |
| **Legal Advisor** | Legal and compliance sections | Regulatory accuracy |
| **Domain Expert** | Market and industry sections | Industry accuracy |
| **Growth Lead** | Go-to-market sections | Strategy coherence |
| **Incentive Designer** | Incentive and mechanism sections | Mechanism integrity |
| **UX Designer** | User experience sections | UX accuracy |
| **Data Analyst** | Metrics and measurement sections | Metric definitions |

Each reviewer confirms accuracy or flags specific issues for the orchestrator to resolve.
