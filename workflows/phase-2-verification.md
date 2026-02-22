# Phase 2: Verification & Incentive Design

## Objective

Design the technical architecture, verification mechanisms, and incentive systems that make the product work. This phase transforms the vision from Phase 1 into a concrete system design with clear mechanics for how value is created, verified, and distributed.

## Participating Agents

| Agent | Role in This Phase |
|-------|-------------------|
| **Systems Architect** (primary) | Designs the technical architecture and verification infrastructure |
| **Incentive Designer** (primary) | Designs the incentive mechanisms, token/point economy, and game theory |
| **Security Specialist** (primary) | Performs threat modeling and identifies fraud vectors |
| **Domain Expert** (supporting) | Validates that technical design matches industry requirements |
| **Data Analyst** (supporting) | Defines monitoring metrics for verification and incentive health |

## Inputs

- All outputs from `outputs/phase-1-vision/`
- `docs/project-brief.md`

## Workflow

### Step 1: Architecture Foundation (Systems Architect)

The Systems Architect reads Phase 1 outputs and designs the system architecture.

**Systems Architect tasks:**
- Produce a high-level system architecture diagram
- Define key components and their responsibilities
- Make and document architecture decisions (ADRs) for critical choices
- Design the data model for core entities (users, accounts, trades, evaluations)
- Define API boundaries and integration points
- Estimate infrastructure costs at launch and 10x scale
- Identify technical risks and dependencies

### Step 2: Incentive System Design (Incentive Designer)

The Incentive Designer reads Phase 1 outputs and the architecture to design the incentive mechanics.

**Incentive Designer tasks:**
- Map all actors and their incentives
- Design the core incentive mechanisms (evaluation rules, reward structures, progression systems)
- If tokens or points are involved: design the complete economy (supply, distribution, utility, sinks)
- Analyze gaming vectors for each mechanism
- Design countermeasures for identified exploits
- Model system dynamics at 100, 10K, and 1M user scale
- Conduct sensitivity analysis on key assumptions

### Step 3: Security & Fraud Assessment (Security Specialist)

The Security Specialist reviews the architecture and incentive design for vulnerabilities.

**Security Specialist tasks:**
- Perform STRIDE threat modeling on the architecture
- Identify fraud scenarios specific to the domain (trader verification fraud, performance manipulation)
- Assess incentive mechanisms for exploitation potential
- Evaluate identity verification requirements and approaches
- Produce a prioritized risk register
- Recommend security controls with cost/benefit analysis
- Define a phased security roadmap (launch vs. scale)

### Step 4: Domain Validation (Domain Expert)

The Domain Expert reviews the technical and incentive design against industry reality.

**Domain Expert tasks:**
- Validate that the evaluation rules make sense for real traders
- Assess whether the incentive design would attract the right trader segments
- Identify industry-specific technical requirements (platform integrations, data feeds)
- Flag any design decisions that contradict industry norms or expectations

### Step 5: Monitoring Framework (Data Analyst)

The Data Analyst defines how the verification and incentive systems will be monitored.

**Data Analyst tasks:**
- Define metrics for verification system health (accuracy, speed, false positives/negatives)
- Define metrics for incentive system health (gaming detection, reward distribution, user behavior)
- Specify data collection requirements for the technical architecture
- Design anomaly detection criteria for fraud monitoring

### Step 6: Integration (Systems Architect + Incentive Designer)

The primary agents reconcile their designs and produce integrated outputs.

## Outputs

All outputs go to `outputs/phase-2-verification/`.

### Required Deliverables

1. **Technical Architecture** — System diagram, component inventory, ADRs, data model
2. **Incentive System Design** — Actor maps, mechanism specifications, gaming analysis, economy model
3. **Security Assessment** — Threat model, fraud scenarios, risk register, security roadmap
4. **Domain Validation Report** — Expert assessment of design against industry reality
5. **Monitoring Specifications** — Metrics, alerting criteria, data requirements
6. **Technical Risk Register** — Ranked risks with mitigation strategies
7. **Open Questions** — For subsequent phases (especially legal implications)

### Quality Criteria

- [ ] Architecture diagram is interpretable without verbal explanation
- [ ] At least 3 ADRs cover the most significant technical decisions
- [ ] Incentive mechanisms have been red-teamed with at least 5 gaming scenarios
- [ ] Security assessment covers application, infrastructure, and fraud layers
- [ ] Domain expert has validated key design decisions against industry norms
- [ ] Monitoring metrics are precisely defined with data source and collection method
- [ ] All inter-agent dependencies are resolved or flagged

## Phase Gate

Phase 2 is complete when all primary agents have produced their deliverables and cross-reviewed each other's outputs for consistency. The integrated design becomes input for Phase 3 (legal review) and Phase 4 (growth strategy).
