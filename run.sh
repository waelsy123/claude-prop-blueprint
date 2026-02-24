#!/usr/bin/env bash
set -euo pipefail

# Blueprint Pitch Generator — Multi-Agent Debate Pipeline
# Usage: ./run.sh
# Prerequisite: Fill in docs/project-brief.md with your concept first
#
# This launches a single orchestrator (Product Lead) that creates a team
# of specialized agents, facilitates iterative debate rounds per phase,
# and produces the final consolidated blueprint.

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

# Preflight checks
if ! command -v claude &> /dev/null; then
    fail "claude CLI not found. Install Claude Code first."
fi

if [ ! -f "$BRIEF" ]; then
    fail "Project brief not found at $BRIEF"
fi

if grep -q '^\[Your project/product name\]' "$BRIEF"; then
    fail "Project brief is still the template. Fill in docs/project-brief.md first, then re-run."
fi

# Ensure output directories exist
for phase in phase-1-vision phase-2-verification phase-3-legal phase-4-growth phase-5-final; do
    mkdir -p "$ROOT/outputs/$phase/deliverables"
done

log "Starting multi-agent blueprint generation pipeline"
log "Project brief: $BRIEF"
echo ""
log "This launches a Product Lead orchestrator that will:"
log "  1. Create a team of specialized agents"
log "  2. Run 5 phases of iterative debate"
log "  3. Agents produce, challenge, revise, and converge"
log "  4. Each phase ends only when debate converges"
log "  5. Final blueprint is consolidated from all phases"
echo ""
log "You can watch the orchestration unfold in real time."
echo ""

# Launch the orchestrator
# - Uses the orchestrator agent (Product Lead + team management)
# - High max-turns to accommodate 5 phases of multi-agent debate
# - No --print flag: interactive mode needed for team tools
claude --dangerously-skip-permissions --agent orchestrator \
  --max-turns 200 \
  "You are the Blueprint Orchestrator. Begin the multi-agent blueprint generation pipeline.

Read these files first, in this order:
1. workflows/orchestrator-instructions.md — your complete operating protocol
2. workflows/agent-phase-map.md — which agents to spawn per phase
3. docs/project-brief.md — the project concept

Then read each phase workflow:
4. workflows/phase-1-vision.md
5. workflows/phase-2-verification.md
6. workflows/phase-3-legal.md
7. workflows/phase-4-growth.md
8. workflows/phase-5-final.md

Follow the orchestration protocol exactly:
- Create the team
- For each phase: spawn agents with rich context, facilitate production, challenge, and revision rounds
- Do NOT skip challenge rounds — the debate is the product
- Only declare a phase final when agents have converged (agreed or exhausted questions)
- Write debate logs capturing how ideas were stress-tested
- Consolidate each phase before moving to the next
- Produce the final blueprint, executive summary, and assumption register

Start now with Phase 1."

log ""
log "═══ PIPELINE COMPLETE ═══"
echo ""
log "Final outputs:"
echo "  Blueprint:         outputs/phase-5-final/blueprint.md"
echo "  Executive Summary: outputs/phase-5-final/executive-summary.md"
echo "  Assumptions:       outputs/phase-5-final/assumptions.md"
echo ""
log "Phase outputs:"
for phase in phase-1-vision phase-2-verification phase-3-legal phase-4-growth phase-5-final; do
    if [ -d "$ROOT/outputs/$phase/deliverables" ]; then
        count=$(find "$ROOT/outputs/$phase/deliverables" -name "*.md" 2>/dev/null | wc -l | tr -d ' ')
        echo "  $phase: $count deliverables"
    fi
done
echo ""
log "Debate logs:"
for phase in phase-1-vision phase-2-verification phase-3-legal phase-4-growth phase-5-final; do
    if [ -f "$ROOT/outputs/$phase/debate-log.md" ]; then
        echo "  $phase/debate-log.md ✓"
    fi
done
