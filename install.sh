#!/bin/bash
# PO Skills Installer — Mac/Linux version
set -e

echo "🚀 Cài đặt PO Skills cho Claude Code"
echo "======================================"
echo ""
echo "Bạn muốn cài skills ở đâu?"
echo "  1. Dùng cho tất cả project (Global ~/.claude/skills)"
echo "  2. Chỉ dùng cho project hiện tại (./.claude/skills)"
read -p "Chọn [1/2]: " choice

if [ "$choice" = "2" ]; then
  DEST="$(pwd)/.claude/skills"
else
  DEST="$HOME/.claude/skills"
fi

mkdir -p "$DEST"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cp -R "$SCRIPT_DIR/skills/"* "$DEST/"

echo ""
echo "✅ Đã cài đặt 12 skills vào: $DEST"
echo ""
echo "Danh sách skills:"
echo "  /po-help             — 🆘 Hướng dẫn dùng skills (gọi khi bí)"
echo "  /github-sync         — Đồng bộ code với GitHub"
echo "  /gitlab-ui-sync      — Đồng bộ code với GitLab nội bộ"
echo "  /gitlab-docs-sync    — Đồng bộ tài liệu với GitLab"
echo "  /epic-writer         — Viết Epic document"
echo "  /story-writer        — Tạo User Stories"
echo "  /sprint-planner      — Lập kế hoạch Sprint"
echo "  /task-definer        — Định nghĩa Tasks cho dev"
echo "  /feature-brainstorm  — Brainstorm tính năng mới"
echo "  /feature-analyzer    — Phân tích tính năng hiện có"
echo "  /ui-structure-reader — Đọc cấu trúc UI code"
echo "  /ui-component-editor — Sửa UI theo mô tả"
echo ""
echo "👉 Mở Claude Code và gõ / để thấy danh sách skills"
