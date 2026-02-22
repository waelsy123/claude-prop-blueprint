# Phase 3: Legal & Risk Assessment

## Objective

Analyze the regulatory landscape, identify compliance requirements, assess legal risks, and recommend corporate structure and compliance strategy. This phase ensures the blueprint is built on legally defensible foundations and identifies showstopper risks before they become expensive surprises.

## Participating Agents

| Agent | Role in This Phase |
|-------|-------------------|
| **Legal Advisor** (primary) | Regulatory mapping, risk classification, compliance strategy |
| **Security Specialist** (supporting) | Aligns security controls with regulatory requirements |
| **Domain Expert** (supporting) | Provides industry-specific regulatory precedents and context |
| **Incentive Designer** (supporting) | Assesses whether incentive mechanisms trigger regulatory concerns |
| **Product Lead** (supporting) | Evaluates product impact of compliance requirements |

## Inputs

- All outputs from `outputs/phase-1-vision/`
- All outputs from `outputs/phase-2-verification/`
- `docs/project-brief.md`

## Workflow

### Step 1: Regulatory Mapping (Legal Advisor)

The Legal Advisor reads all prior outputs and maps the complete regulatory landscape.

**Legal Advisor tasks:**
- Identify all regulatory regimes that apply to the product
- Map each product feature to regulatory triggers
- Apply classification tests (Howey Test for securities, MSB for money transmission)
- Assess KYC/AML obligations based on the business model
- Evaluate data protection requirements (GDPR, CCPA) based on the data model
- Identify required licenses and registrations by jurisdiction
- Estimate compliance costs and timelines

### Step 2: Token/Incentive Regulatory Review (Legal Advisor + Incentive Designer)

If the system involves tokens, points, or novel financial incentives, conduct specific regulatory analysis.

**Legal Advisor tasks:**
- Classify tokens/points under securities law frameworks
- Assess whether the incentive design triggers investment contract analysis
- Evaluate marketing claims for regulatory compliance
- Review reward distribution mechanisms for tax and reporting implications

**Incentive Designer tasks:**
- Identify which incentive features create the most regulatory exposure
- Propose alternative designs that achieve the same goals with lower regulatory risk
- Assess the impact of regulatory constraints on mechanism effectiveness

### Step 3: Industry-Specific Legal Context (Domain Expert)

**Domain Expert tasks:**
- Provide precedents from prop firm industry regulatory actions
- Identify jurisdictions with favorable or hostile regulatory environments for this model
- Assess the regulatory trajectory of the industry (tightening or loosening)
- Flag industry practices that have attracted regulatory scrutiny

### Step 4: Security-Compliance Alignment (Security Specialist)

**Security Specialist tasks:**
- Map security controls to regulatory requirements (which controls satisfy which regulations)
- Identify gaps where security controls don't meet regulatory standards
- Assess audit trail completeness against regulatory requirements
- Review incident response procedures against regulatory notification obligations

### Step 5: Risk Classification & Strategy (Legal Advisor)

The Legal Advisor integrates all inputs and produces the final risk classification.

**Legal Advisor tasks:**
- Classify all legal risks (showstopper / material / manageable / monitored)
- Recommend corporate structure and jurisdictional strategy
- Propose compliance roadmap with phasing
- Identify required disclosures and terms
- Scan regulatory horizon for upcoming changes
- Draft open questions requiring formal legal opinion

### Step 6: Product Impact Assessment (Product Lead)

**Product Lead tasks:**
- Evaluate which compliance requirements affect the product design
- Identify features that may need to be modified, deferred, or removed
- Assess the impact on user experience and go-to-market timeline
- Update the assumption register with legal/regulatory assumptions

## Outputs

All outputs go to `outputs/phase-3-legal/`.

### Required Deliverables

1. **Regulatory Landscape** — Complete mapping of applicable regulations with requirements and costs
2. **Risk Classification** — All risks categorized with mitigation strategies
3. **Token/Incentive Regulatory Analysis** — Specific assessment of financial mechanism compliance
4. **Corporate Structure Recommendation** — Recommended entity structure with jurisdictional rationale
5. **Compliance Roadmap** — Phased compliance plan with prerequisites and dependencies
6. **Required Disclosures** — List of disclosures with regulatory basis
7. **Product Impact Summary** — How compliance requirements affect product design and timeline
8. **Regulatory Horizon** — Upcoming regulatory changes and preparation recommendations

### Quality Criteria

- [ ] Analysis covers at minimum US (federal + key states), EU, and UK jurisdictions
- [ ] Each regulatory requirement is linked to a specific regulation or guidance
- [ ] Risk classification uses consistent criteria and is internally coherent
- [ ] Showstopper risks have concrete resolution paths with cost estimates
- [ ] Corporate structure recommendation considers at least 3 jurisdictional options
- [ ] Compliance roadmap is phased with clear dependencies
- [ ] All outputs include the standard legal disclaimer

## Phase Gate

Phase 3 is complete when the Legal Advisor has classified all identified risks and confirmed that no unresolved showstoppers prevent progression. If showstoppers exist, they must have documented resolution paths before proceeding to Phase 4.
