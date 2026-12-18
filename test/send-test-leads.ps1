# Sends the 10 bilingual test leads to your n8n webhook and prints the JSON responses.
# Usage:  .\send-test-leads.ps1 -Url "http://localhost:5678/webhook-test/lead-intake"
param([string]$Url = "http://localhost:5678/webhook-test/lead-intake")
$data = Get-Content -Raw -Encoding UTF8 "$PSScriptRoot\test-leads.json" | ConvertFrom-Json
foreach ($lead in $data.leads) {
  $body = $lead | ConvertTo-Json -Compress
  $sw = [Diagnostics.Stopwatch]::StartNew()
  try {
    $r = Invoke-RestMethod -Uri $Url -Method Post -ContentType "application/json; charset=utf-8" `
         -Body ([Text.Encoding]::UTF8.GetBytes($body))
    Write-Host ("{0,-22} {1,5}ms  {2}" -f $lead.name, $sw.ElapsedMilliseconds, ($r | ConvertTo-Json -Compress)) -ForegroundColor Green
  } catch {
    Write-Host ("{0,-22} {1,5}ms  HTTP {2}" -f $lead.name, $sw.ElapsedMilliseconds, $_.Exception.Response.StatusCode.value__) -ForegroundColor Yellow
  }
}
