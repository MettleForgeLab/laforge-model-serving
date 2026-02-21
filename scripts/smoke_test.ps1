Write-Host "[smoke] A models"
curl.exe -s http://localhost:8000/v1/models | Out-Host
Write-Host "[smoke] B models"
curl.exe -s http://localhost:8001/v1/models | Out-Host

$payloadA = @{
  model="mistralai/Mistral-7B-Instruct-v0.2"
  messages=@(@{role="user";content="Say hi in five words."})
  stream=$false
} | ConvertTo-Json -Depth 5
$payloadA | curl.exe -s -H "Content-Type: application/json" --data-binary "@-" http://localhost:8000/v1/chat/completions | Out-Host

$payloadB = @{
  model="casperhansen/llama-3-8b-instruct-awq"
  messages=@(@{role="user";content="Say hi in five words."})
  stream=$false
} | ConvertTo-Json -Depth 5
$payloadB | curl.exe -s -H "Content-Type: application/json" --data-binary "@-" http://localhost:8001/v1/chat/completions | Out-Host

Write-Host "[smoke] OK"