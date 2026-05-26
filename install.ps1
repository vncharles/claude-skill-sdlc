# PO Skills Installer — Windows version

Write-Host "🚀 Cài đặt PO Skills cho Claude Code" -ForegroundColor Cyan
Write-Host "======================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Bạn muốn cài skills ở đâu?"
Write-Host "  1. Dùng cho tất cả project (Global %USERPROFILE%\.claude\skills)"
Write-Host "  2. Chỉ dùng cho project hiện tại (.\.claude\skills)"
$choice = Read-Host "Chọn [1/2]"

if ($choice -eq "2") {
  $dest = Join-Path (Get-Location) ".claude\skills"
} else {
  $dest = Join-Path $env:USERPROFILE ".claude\skills"
}

New-Item -ItemType Directory -Force -Path $dest | Out-Null

$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$source = Join-Path $scriptDir "skills\*"
Copy-Item -Path $source -Destination $dest -Recurse -Force

Write-Host ""
Write-Host "✅ Đã cài đặt 12 skills vào: $dest" -ForegroundColor Green
Write-Host ""
Write-Host "Danh sách skills:"
Write-Host "  /po-help             — 🆘 Hướng dẫn dùng skills (gọi khi bí)"
Write-Host "  /github-sync         — Đồng bộ code với GitHub"
Write-Host "  /gitlab-ui-sync      — Đồng bộ code với GitLab nội bộ"
Write-Host "  /gitlab-docs-sync    — Đồng bộ tài liệu với GitLab"
Write-Host "  /epic-writer         — Viết Epic document"
Write-Host "  /story-writer        — Tạo User Stories"
Write-Host "  /sprint-planner      — Lập kế hoạch Sprint"
Write-Host "  /task-definer        — Định nghĩa Tasks cho dev"
Write-Host "  /feature-brainstorm  — Brainstorm tính năng mới"
Write-Host "  /feature-analyzer    — Phân tích tính năng hiện có"
Write-Host "  /ui-structure-reader — Đọc cấu trúc UI code"
Write-Host "  /ui-component-editor — Sửa UI theo mô tả"
Write-Host ""
Write-Host "👉 Mở Claude Code và gõ / để thấy danh sách skills" -ForegroundColor Yellow
