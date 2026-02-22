#!/usr/bin/env bash
set -euo pipefail

# Blueprint Pitch Generator — Full Pipeline
# Usage: ./run.sh
# Prerequisite: Fill in docs/project-brief.md with your concept first

ROOT="$(cd "$(dirname "$0")" && pwd)"
BRIEF="$ROOT/docs/project-brief.md"

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

log()  { echo -e "${GREEN}[PIPELINE]${NC} $1"; }
warn() { echo -e "${YELLOW}[WARNING]${NC} $1"; }
fail() { echo -e "${RED}[ERROR]${NC} $1"; exit 1; }

# Preflight check
if ! command -v claude &> /dev/null; then
    fail "claude CLI not found. Install Claude Code first."
fi

if [ ! -f "$BRIEF" ]; then
    fail "Project brief not found at $BRIEF"
fi

if grep -q '^\[Your project/product name\]' "$BRIEF"; then
    fail "Project brief is still the template. Fill in docs/project-brief.md first, then re-run."
fi

log "Starting full blueprint generation pipeline"
log "Project brief: $BRIEF"
echo ""

########################################################################
# PHASE 1: Vision & Problem Framing
########################################################################
log "═══ PHASE 1: Vision & Problem Framing ═══"

claude --agent product-lead --print \
  --output-format text \
  --max-turns 30 \
  "You are executing Phase 1 of the blueprint pipeline. Read these files carefully:
- docs/project-brief.md (the raw concept)
- workflows/phase-1-vision.md (your instructions for this phase)
- .claude/agents/domain-expert.md (so you can also think from the domain expert perspective)
- .claude/agents/data-analyst.md (so you can also think from the data analyst perspective)
- .claude/agents/ux-designer.md (so you can also think from the UX designer perspective)

Execute ALL steps in the Phase 1 workflow. You must play all participating agent roles yourself:
1. As Product Lead: problem statement, value proposition, assumption mapping
2. As Domain Expert: industry validation, competitive landscape, market reality check
3. As Data Analyst: market sizing, benchmark metrics, measurement criteria
4. As UX Designer: user personas, current journey mapping

Produce comprehensive, substantive output for EACH deliverable listed in the workflow.
Do NOT produce shallow or placeholder content — every section must have real analysis.

Write the COMPLETE Phase 1 output as a single consolidated markdown file to:
outputs/phase-1-vision/phase-1-output.md

Include all required deliverables from the workflow file. Flag open questions for later phases." \
  > /dev/null 2>&1

if [ -f "$ROOT/outputs/phase-1-vision/phase-1-output.md" ]; then
    log "Phase 1 complete — output written"
else
    warn "Phase 1 output file not found — check for errors"
fi
echo ""

########################################################################
# PHASE 2: Verification & Incentive Design
########################################################################
log "═══ PHASE 2: Verification & Incentive Design ═══"

claude --agent systems-architect --print \
  --output-format text \
  --max-turns 30 \
  "You are executing Phase 2 of the blueprint pipeline. Read these files carefully:
- docs/project-brief.md
- workflows/phase-2-verification.md (your instructions for this phase)
- outputs/phase-1-vision/phase-1-output.md (Phase 1 results — build on these)
- .claude/agents/incentive-designer.md (so you can also think from the incentive designer perspective)
- .claude/agents/security-specialist.md (so you can also think from the security specialist perspective)
- .claude/agents/domain-expert.md (domain expert perspective)
- .claude/agents/data-analyst.md (data analyst perspective)

Execute ALL steps in the Phase 2 workflow. You must play all participating agent roles yourself:
1. As Systems Architect: full technical architecture, ADRs, data model, failure modes, cost estimates
2. As Incentive Designer: actor mapping, mechanism design, token/point economy, gaming analysis, sensitivity analysis
3. As Security Specialist: STRIDE threat model, fraud scenarios, risk register, security roadmap
4. As Domain Expert: validate design against industry reality
5. As Data Analyst: monitoring metrics, data requirements

Produce comprehensive, substantive output for EACH deliverable.
Do NOT produce shallow content — include specific technologies, concrete numbers, and real tradeoff analysis.

Write the COMPLETE Phase 2 output as a single consolidated markdown file to:
outputs/phase-2-verification/phase-2-output.md

Include all required deliverables from the workflow file." \
  > /dev/null 2>&1

if [ -f "$ROOT/outputs/phase-2-verification/phase-2-output.md" ]; then
    log "Phase 2 complete — output written"
else
    warn "Phase 2 output file not found — check for errors"
fi
echo ""

########################################################################
# PHASE 3: Legal & Risk Assessment
########################################################################
log "═══ PHASE 3: Legal & Risk Assessment ═══"

claude --agent legal-advisor --print \
  --output-format text \
  --max-turns 30 \
  "You are executing Phase 3 of the blueprint pipeline. Read these files carefully:
- docs/project-brief.md
- workflows/phase-3-legal.md (your instructions for this phase)
- outputs/phase-1-vision/phase-1-output.md (Phase 1 results)
- outputs/phase-2-verification/phase-2-output.md (Phase 2 results)
- .claude/agents/security-specialist.md (security perspective for compliance alignment)
- .claude/agents/domain-expert.md (domain expert for industry regulatory context)
- .claude/agents/incentive-designer.md (incentive designer for token/mechanism regulatory analysis)

Execute ALL steps in the Phase 3 workflow. You must play all participating agent roles yourself:
1. As Legal Advisor: regulatory mapping, risk classification, corporate structure, compliance roadmap, required disclosures, horizon scanning
2. As Security Specialist: align security controls with regulatory requirements
3. As Domain Expert: industry-specific regulatory precedents and context
4. As Incentive Designer: assess regulatory impact on incentive mechanisms
5. As Product Lead: evaluate product impact of compliance requirements

Produce comprehensive, substantive output for EACH deliverable.
Cover US (federal + key states), EU, and UK jurisdictions at minimum.
Be specific about which regulations apply and why.

Write the COMPLETE Phase 3 output as a single consolidated markdown file to:
outputs/phase-3-legal/phase-3-output.md

Include the standard legal disclaimer. Include all required deliverables from the workflow file." \
  > /dev/null 2>&1

if [ -f "$ROOT/outputs/phase-3-legal/phase-3-output.md" ]; then
    log "Phase 3 complete — output written"
else
    warn "Phase 3 output file not found — check for errors"
fi
echo ""

########################################################################
# PHASE 4: Growth & Adoption Strategy
########################################################################
log "═══ PHASE 4: Growth & Adoption Strategy ═══"

claude --agent growth-lead --print \
  --output-format text \
  --max-turns 30 \
  "You are executing Phase 4 of the blueprint pipeline. Read these files carefully:
- docs/project-brief.md
- workflows/phase-4-growth.md (your instructions for this phase)
- outputs/phase-1-vision/phase-1-output.md (Phase 1 results)
- outputs/phase-2-verification/phase-2-output.md (Phase 2 results)
- outputs/phase-3-legal/phase-3-output.md (Phase 3 results)
- .claude/agents/ux-designer.md (UX perspective for onboarding design)
- .claude/agents/incentive-designer.md (incentive perspective for referral/engagement mechanics)
- .claude/agents/data-analyst.md (data perspective for growth metrics)
- .claude/agents/domain-expert.md (domain perspective for community dynamics)

Execute ALL steps in the Phase 4 workflow. You must play all participating agent roles yourself:
1. As Growth Lead: channel strategy, community plan, go-to-market sequence, trust-building roadmap
2. As UX Designer: complete onboarding flow with wireframes and copy
3. As Incentive Designer: referral mechanics, engagement loops, retention incentives
4. As Data Analyst: growth metrics framework, experiment designs, analytics instrumentation
5. As Domain Expert: validate channels and tactics against real community behavior
6. As Legal Advisor: marketing compliance review

Produce comprehensive, substantive output for EACH deliverable.
Include specific tactics with CAC estimates, not just channel names.

Write the COMPLETE Phase 4 output as a single consolidated markdown file to:
outputs/phase-4-growth/phase-4-output.md

Include all required deliverables from the workflow file." \
  > /dev/null 2>&1

if [ -f "$ROOT/outputs/phase-4-growth/phase-4-output.md" ]; then
    log "Phase 4 complete — output written"
else
    warn "Phase 4 output file not found — check for errors"
fi
echo ""

########################################################################
# PHASE 5: Final Blueprint Consolidation
########################################################################
log "═══ PHASE 5: Final Blueprint Consolidation ═══"

claude --agent product-lead --print \
  --output-format text \
  --max-turns 50 \
  "You are executing Phase 5 — the FINAL consolidation of the blueprint pitch.

Read EVERY file carefully:
- docs/project-brief.md
- workflows/phase-5-final.md (your consolidation instructions)
- outputs/phase-1-vision/phase-1-output.md
- outputs/phase-2-verification/phase-2-output.md
- outputs/phase-3-legal/phase-3-output.md
- outputs/phase-4-growth/phase-4-output.md

Your job is to synthesize ALL phase outputs into a single, coherent, investable blueprint pitch document.

Follow the exact structure defined in workflows/phase-5-final.md:
1. Read ALL outputs from ALL phases
2. Identify and resolve contradictions (document your reasoning)
3. Fill gaps — if something should be covered but wasn't, add it
4. Ensure narrative consistency — this must read as ONE document, not pasted sections
5. Write the executive summary LAST after everything else is assembled
6. Include a substantive 'What We Don't Know' section
7. Include appendices with detailed supporting material

The final document must be:
- Comprehensive (cover all 15 sections in the blueprint structure)
- Coherent (reads as a unified narrative, not a collage)
- Honest (flags uncertainties and assumptions explicitly)
- Actionable (clear next steps and resource requirements)
- Investable (an informed reader would understand the opportunity and risks)

Write the COMPLETE final blueprint to:
outputs/phase-5-final/blueprint.md

Also write a standalone executive summary to:
outputs/phase-5-final/executive-summary.md

Also write the consolidated assumption register to:
outputs/phase-5-final/assumptions.md

This is the most important phase. Take your time. Be thorough." \
  > /dev/null 2>&1

if [ -f "$ROOT/outputs/phase-5-final/blueprint.md" ]; then
    log "Phase 5 complete — final blueprint written"
else
    warn "Phase 5 output file not found — check for errors"
fi
echo ""

########################################################################
# DONE
########################################################################
log "═══ PIPELINE COMPLETE ═══"
echo ""
log "Final outputs:"
echo "  Blueprint:         outputs/phase-5-final/blueprint.md"
echo "  Executive Summary: outputs/phase-5-final/executive-summary.md"
echo "  Assumptions:       outputs/phase-5-final/assumptions.md"
echo ""
log "Phase outputs (for reference):"
echo "  Phase 1 (Vision):        outputs/phase-1-vision/phase-1-output.md"
echo "  Phase 2 (Verification):  outputs/phase-2-verification/phase-2-output.md"
echo "  Phase 3 (Legal):         outputs/phase-3-legal/phase-3-output.md"
echo "  Phase 4 (Growth):        outputs/phase-4-growth/phase-4-output.md"
