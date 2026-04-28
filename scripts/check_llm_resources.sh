#!/bin/bash

# --- CONFIG ---
OLLAMA_BIN="/data/llms/dist/bin/ollama"
export OLLAMA_MODELS="/data/llms/models"

echo "===================================================="
echo "🧠 ANTIGRAVITY LLM RESOURCE DIAGNOSTIC"
echo "===================================================="

# 1. Ollama Status
echo -e "\n[1] OLLAMA STATUS"
if pgrep -x "ollama" > /dev/null; then
    echo "✅ Ollama server is RUNNING"
    $OLLAMA_BIN ps
else
    echo "❌ Ollama server is STOPPED"
    echo "🚀 Starting Ollama in background..."
    mkdir -p "/apps/Akash-brain/logs"
    nohup $OLLAMA_BIN serve > "/apps/Akash-brain/logs/ollama.log" 2>&1 &
    sleep 3 # Wait for initialization
    if pgrep -x "ollama" > /dev/null; then
        echo "✅ Ollama server is now RUNNING"
        $OLLAMA_BIN ps
    else
        echo "❌ CRITICAL: Failed to start Ollama. Check /apps/Akash-brain/logs/ollama.log"
    fi
fi

# 2. GPU Utilization (NVIDIA T600)
echo -e "\n[2] GPU UTILIZATION (T600 4GB)"
if command -v nvidia-smi &> /dev/null; then
    nvidia-smi --query-gpu=name,memory.total,memory.used,utilization.gpu --format=csv,noheader
else
    echo "❌ nvidia-smi not found"
fi

# 3. CPU & RAM Status
echo -e "\n[3] CPU & SYSTEM RAM (32GB Total)"
free -h | awk '/^Mem:/ {print "RAM Used: " $3 " / " $2}'
nproc | awk '{print "CPU Cores: " $1}'

# 4. MODEL SETUP CHECK
echo -e "\n[4] MODEL SETUP CHECK"
ROUTER_CONFIG="/apps/Akash-brain/config/router.json"
if [ -f "$ROUTER_CONFIG" ]; then
    REQUIRED_MODELS=$(jq -r '.tiers[].local' "$ROUTER_CONFIG" | sort -u)
    INSTALLED_MODELS=$($OLLAMA_BIN list | awk 'NR>1 {print $1}')
    
    for MODEL in $REQUIRED_MODELS; do
        if echo "$INSTALLED_MODELS" | grep -q "^$MODEL$"; then
            echo "✅ Model $MODEL is already installed."
        else
            echo "❌ Model $MODEL is MISSING."
            echo "🚀 Pulling $MODEL (this may take a while)..."
            $OLLAMA_BIN pull "$MODEL"
        fi
    done
else
    echo "⚠️  Router config not found at $ROUTER_CONFIG. Skipping model check."
fi

# 5. RECOMMENDATION ENGINE
echo -e "\n===================================================="
echo "💡 RECOMMENDATIONS"
echo "===================================================="

VRAM_USED=$(nvidia-smi --query-gpu=memory.used --format=csv,noheader,nounits | tr -d ' ')
RAM_FREE=$(free -m | awk '/^Mem:/ {print $4}')

# Check for VRAM Bottleneck
if [ "$VRAM_USED" -gt 3500 ]; then
    echo "⚠️  VRAM CRITICAL: Your 4GB T600 is nearly full."
    echo "   -> Recommended: Set 'OLLAMA_KV_CACHE_TYPE=q8_0' to save space."
fi

# Check for Model Loading
if ! $OLLAMA_BIN ps | grep -q "latest"; then
    echo "ℹ️  NO ACTIVE MODELS: RAM/GPU is currently idle."
else
    echo "🚀 MODEL ACTIVE: Partial offloading is working correctly."
fi

# Final Optimization Check
echo "🛠️  OPTIMIZATION TIP:"
echo "   Ensure 'OLLAMA_FLASH_ATTENTION=1' is set in your environment"
echo "   to maximize performance on your Turing-based T600 GPU."
echo "===================================================="
