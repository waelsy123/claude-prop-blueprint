#!/usr/bin/env bash
# Blueprint Debate Watcher
# Run this in a separate terminal to watch the multi-agent debate in real time.
#
# Usage: ./watch.sh

ROOT="$(cd "$(dirname "$0")" && pwd)"
STREAM="$ROOT/outputs/debate-stream.md"

GREEN='\033[0;32m'
CYAN='\033[0;36m'
NC='\033[0m'

echo -e "${GREEN}╔══════════════════════════════════════════════════╗${NC}"
echo -e "${GREEN}║      Blueprint Debate — Live Stream              ║${NC}"
echo -e "${GREEN}╚══════════════════════════════════════════════════╝${NC}"
echo ""

if [ ! -f "$STREAM" ]; then
    echo -e "${CYAN}Waiting for debate to begin...${NC}"
    echo "(run ./run.sh in another terminal to start the pipeline)"
    echo ""
    # Wait for file to be created
    while [ ! -f "$STREAM" ]; do
        sleep 1
    done
    echo -e "${GREEN}Debate started!${NC}"
    echo ""
fi

# Follow the stream in real time
tail -f "$STREAM"
