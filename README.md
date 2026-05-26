# 🛠️ PO Skills — Bộ công cụ AI cho Product Owner

Bộ 12 skills giúp PO làm việc hiệu quả với Claude Code mà không cần biết Git hay kỹ thuật.

> 💡 **Không biết bắt đầu từ đâu?** Gõ `/po-help` — skill này sẽ hướng dẫn bạn nên dùng skill nào.

## 📦 Cài đặt (chỉ 1 bước)

1. Mở **Claude Code**.
2. Copy đoạn text trong file `INSTALL_PROMPT.txt` và paste vào chat.
3. Chờ Claude Code cài xong (~30 giây).

> ⚠️ **Lưu ý:** Trước khi chia sẻ với PO, agent đóng gói cần thay `[PACKAGE_URL]` trong `INSTALL_PROMPT.txt` bằng URL thật (GitHub Release zip).

### Cài thủ công (nếu cần)

**Mac / Linux:**
```bash
bash install.sh
```

**Windows (PowerShell):**
```powershell
.\install.ps1
```

## 🎯 Danh sách Skills

### 📂 Quản lý Code
| Lệnh | Dùng để làm gì |
|------|----------------|
| `/github-sync` | Kéo/đẩy code với GitHub |
| `/gitlab-ui-sync` | Kéo/đẩy code với GitLab nội bộ |
| `/gitlab-docs-sync` | Kéo/đẩy tài liệu với GitLab |

### 📝 Quản lý Tài liệu
| Lệnh | Dùng để làm gì |
|------|----------------|
| `/epic-writer` | Viết Epic mới |
| `/story-writer` | Tạo User Stories từ Epic |
| `/sprint-planner` | Lên kế hoạch Sprint |
| `/task-definer` | Tạo task list cho dev |

### 💡 Phân tích & Ý tưởng
| Lệnh | Dùng để làm gì |
|------|----------------|
| `/feature-brainstorm` | Brainstorm tính năng mới |
| `/feature-analyzer` | Xem tổng quan tính năng hiện có |

### 🎨 Chỉnh sửa UI
| Lệnh | Dùng để làm gì |
|------|----------------|
| `/ui-structure-reader` | Hiểu cấu trúc code UI |
| `/ui-component-editor` | Sửa UI theo mô tả |

### 🆘 Trợ giúp
| Lệnh | Dùng để làm gì |
|------|----------------|
| `/po-help` | Giải thích skills, gợi ý dùng skill nào, troubleshooting |

## 🔄 Workflow gợi ý hằng ngày

**Buổi sáng:**
1. `/github-sync` → "Kéo code mới nhất về"
2. `/gitlab-ui-sync` → "Đồng bộ từ GitHub sang GitLab"

**Làm việc với tài liệu:**
3. `/feature-analyzer` → xem tổng quan
4. `/feature-brainstorm` → brainstorm ý tưởng
5. `/epic-writer` → viết Epic
6. `/story-writer` → tạo Stories
7. `/sprint-planner` → xếp sprint
8. `/task-definer` → breakdown task
9. `/gitlab-docs-sync` → lưu lên GitLab

**Khi cần sửa UI:**
10. `/ui-structure-reader` → hiểu cấu trúc
11. `/ui-component-editor` → mô tả thay đổi
12. `/github-sync` → đẩy lên GitHub

## 📁 Cấu trúc thư mục PO sẽ thấy

Sau lần đầu chạy, các skill sẽ tự tạo:
```
docs/
├── epics/      ← /epic-writer lưu vào đây
├── stories/    ← /story-writer lưu vào đây
├── sprints/    ← /sprint-planner lưu vào đây
└── tasks/      ← /task-definer lưu vào đây
.po-config.json ← config repo URL (auto-tạo lần đầu)
```

## 🆘 Đổi config

Chỉ cần nói trong chat: `"đổi link GitHub sang https://..."` — skill sẽ tự cập nhật `.po-config.json`.
