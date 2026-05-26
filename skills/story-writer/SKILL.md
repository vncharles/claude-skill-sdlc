---
name: story-writer
description: Break an Epic document into User Stories with acceptance criteria, story points, and priority. All user communication in Vietnamese.
---

# story-writer

Generate User Stories from an existing Epic document.

## Communication rules
- Vietnamese for all PO-facing text.

## Flow

1. List all files in `docs/epics/` (if folder missing, tell PO: "Bạn chưa có Epic nào. Dùng /epic-writer để tạo trước nhé.").
2. Show list, ask: "Bạn muốn breakdown Epic nào?" (PO chọn theo số thứ tự hoặc tên).
3. Read the selected Epic file.
4. Generate 3–8 User Stories covering the Epic scope. Each story uses the template below.
5. Show all stories to PO in chat.
6. Ask: "Bạn muốn chỉnh sửa story nào không? (ví dụ: 'Story 2 đổi AC...', hoặc 'OK lưu luôn')"
7. After approval, save to `docs/stories/STORIES-<epic-kebab>-<YYYYMMDD>.md`.
8. Ask if PO wants to push to GitLab Docs.

## Story template

```markdown
# User Stories — {Epic Name}

## Story 1: {Tên story}
**Là một** {loại người dùng}
**Tôi muốn** {hành động}
**Để** {lợi ích/mục đích}

### Acceptance Criteria
- [ ] AC1: ...
- [ ] AC2: ...
- [ ] AC3: ...

### Story Points: {1/2/3/5/8}
### Độ ưu tiên: {High/Medium/Low}
### Dependencies: {story số... hoặc "Không"}

---
```

## Sizing guidance (internal)
- 1 pt: trivial copy/UI change
- 2 pt: small isolated feature
- 3 pt: typical CRUD screen
- 5 pt: multi-screen flow
- 8 pt: complex integration

## Ending
"Bạn có muốn làm gì tiếp theo? (gợi ý: /sprint-planner để xếp stories vào sprint)"
