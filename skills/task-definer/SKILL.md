---
name: task-definer
description: Break a User Story into concrete technical tasks for developers, classified by type (Frontend/Backend/Database/Testing/DevOps) with hour estimates. All user communication in Vietnamese.
---

# task-definer

Generate a developer-ready task list from a User Story.

## Communication rules
- Vietnamese for all PO-facing text.
- The OUTPUT task file itself can contain technical English for dev, but section headings remain Vietnamese.

## Flow

1. Offer two modes:
   > Bạn muốn:
   > 1. Chọn story có sẵn trong docs/stories/
   > 2. Mô tả trực tiếp story (mình không lưu vào docs/stories/)
2. If mode 1: list `docs/stories/*.md`, ask PO which story.
3. Generate tasks covering all layers needed for the story. For each task:
   - Title (concise, imperative)
   - Type: Frontend / Backend / Database / Testing / DevOps
   - Description (enough context for a dev to start)
   - Estimated hours (1, 2, 4, 8, 16)
   - Dependencies (other tasks)
4. Show task list to PO.
5. Ask for tweaks, then save to `docs/tasks/TASKS-<story-kebab>-<YYYYMMDD>.md`.

## Task list template

```markdown
# Tasks — {Story name}

## Frontend
### FE-1: {Title} ({h}h)
- Description: ...
- Dependencies: ...

## Backend
### BE-1: {Title} ({h}h)
- ...

## Database
### DB-1: ...

## Testing
### QA-1: ...

## DevOps
### OPS-1: ...

---
**Tổng estimate:** {sum}h
```

## Ending
"Bạn có muốn /gitlab-docs-sync để đẩy task list lên GitLab không?"
