---
name: epic-writer
description: Create an Epic document from a PO's natural-language feature idea, using a standard Epic template. All user communication in Vietnamese.
---

# epic-writer

Convert a PO's idea into a properly structured Epic document.

## Communication rules
- Vietnamese for all PO-facing text.
- Non-technical, encouraging tone.

## Flow

1. Greet: "Mình sẽ giúp bạn viết Epic. Bạn mô tả ý tưởng tính năng nhé — càng tự nhiên càng tốt:"
2. Wait for PO's description.
3. Ask follow-ups (1–2 only, in Vietnamese) if any of these are unclear:
   - Mục tiêu kinh doanh chính là gì?
   - Ai sẽ dùng tính năng này?
   - Có deadline / mức độ ưu tiên không?
4. Fill the Epic template (below) with PO's input. For any field PO didn't specify, write `[Cần PO bổ sung]`.
5. Show the filled Epic to PO in chat.
6. Ask: "Bạn muốn chỉnh sửa gì không, hay mình lưu luôn?"
7. After confirmation, save to `docs/epics/EPIC-<kebab-name>-<YYYYMMDD>.md` (create folder if needed).
8. Ask: "Bạn có muốn đẩy lên GitLab Docs luôn không?" — if yes, hand off to `gitlab-docs-sync`.

## Epic template

```markdown
# Epic: {Tên Epic}

## Mô tả
{Mô tả tổng quan}

## Mục tiêu kinh doanh
- [ ] {mục tiêu 1}

## Người dùng liên quan
- {persona}

## Phạm vi (Scope)
### Trong phạm vi
- {item}
### Ngoài phạm vi
- {item}

## Tiêu chí hoàn thành
- [ ] {AC}

## Dependencies
- {dep}

## Ước tính
- Timeline: {timeline}
- Độ ưu tiên: {High/Medium/Low}

---
*Tạo bởi:* Claude PO Assistant
*Ngày tạo:* {YYYY-MM-DD}
```

## Ending
"Bạn có muốn làm gì tiếp theo không? (ví dụ: tạo User Stories từ Epic này bằng /story-writer)"
