# Script khởi tạo Labels cho repo GitHub foodgo-requirements
# Yêu cầu: Đã cài `gh` CLI và chạy `gh auth login`.
# Cách chạy:
#   .\docs\setup-foodgo.ps1 -Repo "OWNER/foodgo-requirements"

param(
    [Parameter(Mandatory = $true)]
    [string]$Repo
)

$ErrorActionPreference = "Stop"

Write-Host "Đang tạo 19 Labels cho FoodGo từ docs/labels.json..." -ForegroundColor Cyan
$labels = Get-Content -Raw -Path "$PSScriptRoot\labels.json" -Encoding UTF8 | ConvertFrom-Json
foreach ($label in $labels) {
    gh label create $label.name --color $label.color --description $label.description --repo $Repo --force | Out-Null
    Write-Host "   - $($label.name)"
}

Write-Host "Hoàn tất! Hãy tạo 14 issues theo docs/labels-and-issues.md và cấu hình Project Kanban 5 cột." -ForegroundColor Green
