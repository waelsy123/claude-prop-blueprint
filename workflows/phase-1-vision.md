# Phase 1: Vision & Problem Framing

## Objective

Establish a clear, compelling, and validated problem statement, target audience definition, value proposition, and competitive positioning. This phase produces the foundational narrative that all subsequent work builds upon.

## Participating Agents

| Agent | Role in This Phase |
|-------|-------------------|
| **Product Lead** (primary) | Owns the problem statement, value prop, and narrative structure |
| **Domain Expert** (primary) | Validates problem reality, provides industry context and competitive data |
| **Data Analyst** (supporting) | Provides market sizing data, benchmark metrics, and measurement criteria |
| **UX Designer** (supporting) | Contributes user persona refinement and journey mapping |

## Inputs

- `docs/project-brief.md` — the raw concept or idea to be developed into a blueprint

## Workflow

### Step 1: Problem Discovery (Product Lead + Domain Expert)

The Product Lead reads the project brief and produces an initial problem statement. The Domain Expert independently assesses whether this problem is real, significant, and underserved in the industry.

**Product Lead tasks:**
- Articulate the problem in specific, measurable terms
- Identify who has this problem (specific persona, not generic segment)
- Quantify the cost of the status quo (what does inaction cost the user?)
- Identify the "why now" — what makes this problem solvable today but not before?

**Domain Expert tasks:**
- Validate or challenge the problem statement using industry knowledge
- Provide specific examples of how this problem manifests in practice
- Identify existing solutions and their limitations (honest assessment)
- Quantify market size for the target segment

### Step 2: Value Proposition Stress Test (Product Lead + Domain Expert)

**Product Lead tasks:**
- Draft a one-sentence value proposition
- Apply the "10x better" test — is this meaningfully better than alternatives?
- Identify the "moment of magic" — when does the user first experience the value?
- Map the value proposition against each competitor

**Domain Expert tasks:**
- Challenge the value proposition with industry reality
- Identify claims that would be met with skepticism by the target audience
- Suggest proof points that would make the value proposition credible

### Step 3: User & Market Context (Data Analyst + UX Designer)

**Data Analyst tasks:**
- Estimate TAM/SAM/SOM with methodology and sources
- Identify key market metrics and benchmarks
- Define the metric that would prove product-market fit

**UX Designer tasks:**
- Develop detailed user personas based on the target audience
- Map the current user journey (how they solve the problem today)
- Identify key pain points and moments of friction

### Step 4: Synthesis (Product Lead)

The Product Lead integrates all inputs into a coherent Phase 1 output, resolving any contradictions and noting open questions for subsequent phases.

## Outputs

All outputs go to `outputs/phase-1-vision/`.

### Required Deliverables

1. **Problem Statement** — Clear articulation of the problem, who has it, and why it matters
2. **Value Proposition** — One-sentence value prop with supporting evidence
3. **Target Audience** — Detailed persona(s) with behavioral context
4. **Competitive Analysis** — Honest landscape with differentiation rationale
5. **Market Sizing** — TAM/SAM/SOM with methodology
6. **Assumption Register** — All assumptions with risk classification
7. **Open Questions** — Questions tagged to specific agents for subsequent phases

### Quality Criteria

- [ ] Problem statement is specific enough to be falsifiable
- [ ] Value proposition passes the "so what?" test at least 3 levels deep
- [ ] Competitive analysis includes at least 5 actual competitors with honest assessment
- [ ] Market sizing uses bottom-up methodology, not just top-down guesses
- [ ] At least 5 critical assumptions are identified and classified
- [ ] Open questions are specific and directed to named agents

## Phase Gate

Phase 1 is complete when the Product Lead has produced all required deliverables and confirmed they are internally consistent. The outputs become inputs for all subsequent phases.
