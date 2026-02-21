#!/usr/bin/env bash
set -euo pipefail

echo "[smoke] A models"
curl -s http://localhost:8000/v1/models | head -c 200; echo
echo "[smoke] B models"
curl -s http://localhost:8001/v1/models | head -c 200; echo

payload='{"model":"mistralai/Mistral-7B-Instruct-v0.2","messages":[{"role":"user","content":"Say hi in five words."}],"stream":false}'
echo "[smoke] A chat"
curl -s http://localhost:8000/v1/chat/completions -H "Content-Type: application/json" -d "$payload" | head -c 250; echo

payloadB='{"model":"casperhansen/llama-3-8b-instruct-awq","messages":[{"role":"user","content":"Say hi in five words."}],"stream":false}'
echo "[smoke] B chat"
curl -s http://localhost:8001/v1/chat/completions -H "Content-Type: application/json" -d "$payloadB" | head -c 250; echo

echo "[smoke] OK"