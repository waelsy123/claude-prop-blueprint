# Claude BluePrint Pitch

A multi-agent collaboration system built on Claude Code that generates comprehensive blueprint pitches through autonomous agent reasoning and structured workflow phases.

## Purpose

This project orchestrates specialized AI agents — each with distinct expertise, personas, and critical thinking capabilities — to collaboratively produce a rigorous, investable blueprint pitch. Rather than relying on a single perspective, the system leverages adversarial review, domain specialization, and structured synthesis to produce outputs that withstand scrutiny from technical, legal, financial, and market perspectives.

## How It Works

### Multi-Agent Debate System

This is not a single-pass generator. The system uses **real multi-agent debate** — separate agents are spawned, assigned work, and then challenge each other's outputs through iterative rounds until they converge (agree or exhaust their questions). Only then does the orchestrator declare a phase final and move on.

**The core loop per phase:**
```
Orchestrator provides rich context → Agents produce deliverables →
Agents challenge each other's work via direct messages →
Agents revise based on feedback → Debate continues until convergence →
Orchestrator declares phase final → Consolidates output → Next phase
```

### Agents

Each agent is defined in `.claude/agents/` and operates as an autonomous Claude Code teammate with:

- **A defined persona** grounding its reasoning in real-world expertise
- **Critical thinking functions** that go beyond summarization into analysis, challenge, and synthesis
- **Domain knowledge** spanning the areas relevant to its role
- **A team participation protocol** for how to produce, challenge, revise, and signal convergence
- **A unique challenge lens** (security asks "how would I break this?", domain expert asks "would this work in reality?", data analyst asks "how would we know?")

Agents are not passive — they challenge assumptions, flag risks, identify gaps, and debate each other directly.

### Agents Roster

| Agent | Role | Primary Focus |
|-------|------|---------------|
| `product-lead` | Product Lead | Vision, problem framing, value proposition, product strategy |
| `domain-expert` | Industry Domain Expert | Industry knowledge, market mechanics, competitive landscape |
| `operations-specialist` | Operations Specialist | Facility planning, staffing, service delivery, capacity |
| `finance-specialist` | Finance Specialist | Financial modeling, entity structure, funding, pricing |
| `systems-architect` | Backend / Systems Architect | Technical architecture, scalability, system design |
| `security-specialist` | Security & Fraud Specialist | Threat modeling, data protection, attack surface analysis |
| `legal-advisor` | Legal & Compliance Advisor | Regulatory analysis, compliance frameworks, risk mitigation |
| `growth-lead` | Growth & Community Lead | Go-to-market, user acquisition, community building |
| `incentive-designer` | Incentive Designer | Game theory, mechanism design, referral mechanics |
| `ux-designer` | UX Designer | User experience, onboarding flows, interface design |
| `data-analyst` | Data Analyst | Metrics, KPIs, data models, analytical frameworks |

### Workflow Phases

The blueprint is produced through five sequential phases, each building on the previous:

```
Phase 1: Vision & Problem Framing
    ↓
Phase 2: Verification & Incentive Design
    ↓
Phase 3: Legal & Risk Assessment
    ↓
Phase 4: Growth & Adoption Strategy
    ↓
Phase 5: Final Blueprint Consolidation
```

See `workflows/` for detailed phase definitions including which agents participate, what they produce, and how outputs feed forward.

## Usage

### Full Pipeline (Recommended)

**Terminal 1** — Run the pipeline:
```bash
# 1. Fill in your project brief
#    Edit docs/project-brief.md with your concept

# 2. Run the pipeline
./run.sh
```

**Terminal 2** — Watch the debate in real time:
```bash
./watch.sh
```

The watcher shows a live stream of agent exchanges — who challenged what, how it was resolved, when phases complete. The stream is also saved to `outputs/debate-stream.md`.

The orchestrator (Product Lead) autonomously:
1. Creates a team and task list
2. Spawns the right agents for each phase
3. Provides each agent with rich contextual briefs
4. Facilitates production → challenge → revision rounds
5. Only advances when agents converge (agree or exhaust questions)
6. Writes debate logs capturing how ideas were stress-tested
7. Consolidates the final blueprint

### Running a Single Agent

You can also run individual agents for standalone tasks:

```bash
claude --agent product-lead "Define the core problem statement for [your concept]"
claude --agent security-specialist "Perform threat modeling on this architecture: [description]"
claude --agent legal-advisor "Analyze the regulatory landscape for [business model]"
```

## Project Structure

```
claude-blueprint-pitch/
├── .claude/
│   └── agents/              # Agent definitions (persona, skills, team protocol)
│       ├── orchestrator.md  # Team orchestrator (extends Product Lead)
│       ├── product-lead.md
│       ├── systems-architect.md
│       ├── security-specialist.md
│       ├── legal-advisor.md
│       ├── domain-expert.md
│       ├── operations-specialist.md
│       ├── finance-specialist.md
│       ├── growth-lead.md
│       ├── incentive-designer.md
│       ├── ux-designer.md
│       └── data-analyst.md
├── workflows/               # Phase definitions and orchestration logic
│   ├── orchestrator-instructions.md  # Master orchestration protocol
│   ├── agent-phase-map.md            # Which agents per phase + challenge pairings
│   ├── phase-1-vision.md
│   ├── phase-2-verification.md
│   ├── phase-3-legal.md
│   ├── phase-4-growth.md
│   └── phase-5-final.md
├── outputs/                  # Generated outputs organized by phase
│   ├── phase-1-vision/
│   │   ├── deliverables/    # Individual agent work products
│   │   ├── debate-log.md    # Challenge trail and resolutions
│   │   └── phase-1-output.md # Consolidated phase output
│   ├── phase-2-verification/
│   ├── phase-3-legal/
│   ├── phase-4-growth/
│   └── phase-5-final/
├── docs/                     # Project documentation and briefs
│   └── project-brief.md
├── examples/                 # Example outputs for reference
│   └── example-agent-output.md
└── README.md
```

## Customization

### Adding New Agents

Create a new `.md` file in `.claude/agents/` following the structure of existing agents. Each agent file should define:

1. **Role and Persona** — who the agent is and what grounds its reasoning
2. **Knowledge Areas** — specific domains the agent draws from
3. **Critical Thinking Functions** — analytical operations the agent performs
4. **Operating Instructions** — how the agent reads inputs, reasons, and produces outputs
5. **Output Format** — the structure of the agent's deliverables

### Modifying Workflows

Edit files in `workflows/` to change phase structure, agent participation, or output requirements. Phases are independent files — you can reorder, skip, or add phases as needed.

### Adapting for Your Domain

The system is domain-agnostic by default. To use it for your project:

1. **Fill in `docs/project-brief.md`** with your concept — this is the primary input that shapes the entire pipeline. The more specific you are about the problem, audience, and business model, the better the output.
2. **Optionally customize `domain-expert.md`** — the Domain Expert agent adapts to any industry based on the project brief, but you can add deeper domain grounding (specific competitors, benchmarks, industry jargon) for better results.
3. **Run `./run.sh`** — the pipeline handles everything else.

## Design Principles

- **Adversarial by default**: Agents challenge each other's assumptions rather than rubber-stamping
- **Structured outputs**: Every agent produces Markdown that integrates into the final document
- **Phase gates**: Each phase must complete before the next begins, ensuring coherent build-up
- **Autonomous reasoning**: Agents think through problems rather than following templates mechanically
- **Transparent reasoning**: Agents show their work — assumptions, tradeoffs, and open questions are explicit
