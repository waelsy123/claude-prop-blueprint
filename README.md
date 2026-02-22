# Claude BluePrint Pitch

A multi-agent collaboration system built on Claude Code that generates comprehensive blueprint pitches through autonomous agent reasoning and structured workflow phases.

## Purpose

This project orchestrates specialized AI agents — each with distinct expertise, personas, and critical thinking capabilities — to collaboratively produce a rigorous, investable blueprint pitch. Rather than relying on a single perspective, the system leverages adversarial review, domain specialization, and structured synthesis to produce outputs that withstand scrutiny from technical, legal, financial, and market perspectives.

## How It Works

### Agents

Each agent is defined in `.claude/agents/` and operates as an autonomous Claude Code agent with:

- **A defined persona** grounding its reasoning in real-world expertise
- **Critical thinking functions** that go beyond summarization into analysis, challenge, and synthesis
- **Domain knowledge** spanning the areas relevant to its role
- **Structured output expectations** so contributions integrate cleanly into the final blueprint

Agents are not passive — they challenge assumptions, flag risks, identify gaps, and propose alternatives.

### Agents Roster

| Agent | Role | Primary Focus |
|-------|------|---------------|
| `product-lead` | Product Lead | Vision, problem framing, value proposition, product strategy |
| `systems-architect` | Backend / Systems Architect | Technical architecture, scalability, system design |
| `security-specialist` | Security & Fraud Specialist | Threat modeling, fraud prevention, attack surface analysis |
| `legal-advisor` | Legal & Compliance Advisor | Regulatory analysis, compliance frameworks, risk mitigation |
| `domain-expert` | Prop Firm Domain Expert | Industry knowledge, market mechanics, competitive landscape |
| `growth-lead` | Growth & Community Lead | Go-to-market, user acquisition, community building |
| `incentive-designer` | Incentive Designer | Tokenomics, game theory, mechanism design |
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

### Running a Single Agent

```bash
# Use Claude Code with a specific agent
claude --agent product-lead "Define the core problem statement and value proposition for [your concept]"

claude --agent systems-architect "Design the technical architecture for the system described in outputs/phase-1-vision/"

claude --agent security-specialist "Perform threat modeling on the architecture in outputs/phase-2-verification/"
```

### Running a Full Workflow Phase

Each phase has a workflow file in `workflows/` that describes:
- Which agents participate
- What inputs they need (from prior phases)
- What outputs they produce
- Review and challenge steps

```bash
# Run the orchestrator for a specific phase
claude --agent product-lead "Execute Phase 1 as described in workflows/phase-1-vision.md using the project context in docs/project-brief.md"
```

### Running the Full Pipeline

For end-to-end blueprint generation:

```bash
# 1. Create your project brief
#    Edit docs/project-brief.md with your concept

# 2. Run phases sequentially, each building on prior outputs
claude --agent product-lead "Execute Phase 1: read docs/project-brief.md and workflows/phase-1-vision.md, produce outputs into outputs/phase-1-vision/"

claude --agent systems-architect "Execute Phase 2: read outputs/phase-1-vision/ and workflows/phase-2-verification.md, produce outputs into outputs/phase-2-verification/"

claude --agent legal-advisor "Execute Phase 3: read all prior outputs and workflows/phase-3-legal.md, produce outputs into outputs/phase-3-legal/"

claude --agent growth-lead "Execute Phase 4: read all prior outputs and workflows/phase-4-growth.md, produce outputs into outputs/phase-4-growth/"

claude --agent product-lead "Execute Phase 5: read ALL outputs and workflows/phase-5-final.md, consolidate into outputs/phase-5-final/"
```

## Project Structure

```
claude-blueprint-pitch/
├── .claude/
│   └── agents/              # Agent definitions (persona, skills, instructions)
│       ├── product-lead.md
│       ├── systems-architect.md
│       ├── security-specialist.md
│       ├── legal-advisor.md
│       ├── domain-expert.md
│       ├── growth-lead.md
│       ├── incentive-designer.md
│       ├── ux-designer.md
│       └── data-analyst.md
├── workflows/               # Phase definitions and collaboration logic
│   ├── phase-1-vision.md
│   ├── phase-2-verification.md
│   ├── phase-3-legal.md
│   ├── phase-4-growth.md
│   └── phase-5-final.md
├── outputs/                  # Generated outputs organized by phase
│   ├── phase-1-vision/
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

### Adapting for Different Domains

The agent definitions reference prop firm / trading verification as the default domain. To adapt:

1. Update `docs/project-brief.md` with your domain context
2. Modify `domain-expert.md` to reflect your industry
3. Adjust other agents' knowledge areas as needed

## Design Principles

- **Adversarial by default**: Agents challenge each other's assumptions rather than rubber-stamping
- **Structured outputs**: Every agent produces Markdown that integrates into the final document
- **Phase gates**: Each phase must complete before the next begins, ensuring coherent build-up
- **Autonomous reasoning**: Agents think through problems rather than following templates mechanically
- **Transparent reasoning**: Agents show their work — assumptions, tradeoffs, and open questions are explicit
