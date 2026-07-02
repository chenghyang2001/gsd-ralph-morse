#!/usr/bin/env bash
cd "$HOME/gsd-ralph-morse"
export PATH="$HOME/.npm-global/bin:$PATH"
echo "START $(date -u +%H:%M:%S)UTC" > .planning-run.log
claude -p "$(cat .gsd-prompt.txt)" --dangerously-skip-permissions --verbose >> .planning-run.log 2>&1
echo "EXIT=$? END $(date -u +%H:%M:%S)UTC" >> .planning-run.log
