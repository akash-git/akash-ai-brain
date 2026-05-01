#!/usr/bin/env bash
# ==============================================================================
# java_loom_bench.sh
# Purpose : Profiling and benchmarking Java Virtual Threads (Loom).
# Usage   : ./java_loom_bench.sh [app_pid]
# ==============================================================================
set -euo pipefail

PID="${1:-}"

if [[ -z "$PID" ]]; then
    echo "Usage: $0 [pid]"
    exit 1
fi

echo "📊 Benchmarking Virtual Threads for PID $PID..."

# 1. Check for pinning (JFR)
echo "🔍 Checking for carrier thread pinning..."
jcmd "$PID" JFR.start name=LoomBench duration=30s settings=default
sleep 32
jcmd "$PID" JFR.stop name=LoomBench filename=loom_bench.jfr

# 2. Dump thread stack
echo "🧵 Dumping thread stacks..."
jcmd "$PID" Thread.dump_to_file -format=json threads.json

# 3. Analyze blocking calls
echo "⚠️  Virtual Thread Summary:"
jcmd "$PID" Thread.print | grep -c "VirtualThread" || echo "0 VirtualThreads found."
