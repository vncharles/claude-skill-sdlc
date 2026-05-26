---
name: feature-analyzer
description: Analyze existing features from code (src/, components/) and docs to report what features exist, completeness, improvement opportunities, and gaps vs documented epics. All user communication in Vietnamese.
---

# feature-analyzer

Audit the current project — what's built, what's partial, what's missing vs docs.

## Communication rules
- Vietnamese for all PO-facing text.

## Flow

1. Scan project:
   - Code: `src/**`, `components/**`, `pages/**`, `app/**` (whichever exist).
   - Docs: `docs/**/*.md`.
2. For code: group by top-level feature folder or by routes/pages. Identify what each represents (login, dashboard, settings, etc.).
3. For docs: list every Epic and its stories.
4. Cross-reference:
   - **Tính năng đã có trong code + có doc:** ✅ Đầy đủ
   - **Có code, không có doc:** ⚠️ Thiếu tài liệu
   - **Có doc, không có code:** 🔴 Chưa làm hoặc làm dở
5. For each feature, give a 1-line completeness assessment ("Hoàn thiện", "Còn thiếu phần X", "Chưa bắt đầu").
6. Identify 3–5 cải thiện có thể làm ngay.
7. Show full report in chat.
8. Ask: "Bạn có muốn mình lưu báo cáo này vào `docs/analysis-<ngày>.md` không?"

## Report template

```markdown
# Báo cáo phân tích tính năng — {YYYY-MM-DD}

## Tổng quan
- Số tính năng phát hiện: {N}
- Số Epic có doc: {N}
- Số Story có doc: {N}

## Danh sách tính năng

### 1. {Feature name}
- **Trạng thái:** ✅ / ⚠️ / 🔴
- **Mô tả:** ...
- **Code path:** `src/...`
- **Doc liên quan:** `docs/epics/...`
- **Đánh giá:** ...

## Gap analysis
- Doc có, code chưa có: ...
- Code có, doc chưa có: ...

## Đề xuất cải thiện
1. ...
2. ...
```

## Ending
"Bạn có muốn làm gì tiếp theo không?"
