#!/bin/bash
set -euo pipefail

echo "=== [provision] Starting ==="

# ── Install DCGM ─────────────────────────────────────────────────────────────
echo "=== [provision] Installing DCGM ==="
sudo apt-get update -y
sudo apt-get install -y datacenter-gpu-manager

# ── Disable tensorboard (supervisorctl) ──────────────────────────────────────
echo "=== [provision] Disabling tensorboard in supervisord ==="
supervisorctl stop tensorboard 2>/dev/null || true

# ── Start DCGM Service ───────────────────────────────────────────────────────
echo "=== [provision] Starting DCGM service ==="
sudo nv-hostengine

# ── Make project directory and clone repo ─────────────────────────────────────
echo "=== [provision] Making Project Directory jas-yize-experiments ==="
cd
sudo mkdir -p /workspace/jas-yize-experiments
cd /workspace/jas-yize-experiments
git clone https://github.com/JaskeeratGit/LLMPowerLaws-New.git .
git checkout jaskeerat_online_inferencing_changes


# ── Sync project dependencies, activate environment, exit any instance of vLLM running
echo "=== [provision] Syncing project dependencies, activating environment, exiting any instance of vLLM running ==="
cd LLMPowerLaws-New
uv sync
source .venv/bin/activate
pkill -f vllm || true


# ── Logging if provisioned successfully ─────────────────────────────────────
echo "=== [provision] Provisioned successfully ===" >> /workspace/jas_yize_provisioning_log.txt

echo "=== [provision] Done ==="
echo "=== [provision] Please modify the .env file with HF_TOKEN ==="

