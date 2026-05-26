---
name: sprint-planner
description: Aggregate User Stories from docs/stories/ and distribute them into sprint plans based on team capacity, priority, and dependencies. All user communication in Vietnamese.
---

# sprint-planner

Build a Sprint Plan from existing User Stories.

## Communication rules
- Vietnamese for all PO-facing text.

## Flow

1. Read all `*.md` files in `docs/stories/`. Extract every story (title, points, priority, dependencies).
2. If no stories found: tell PO to use `/story-writer` first.
3. Ask PO:
   - "Bạn muốn lập kế hoạch cho bao nhiêu sprint?"
   - "Mỗi sprint dài bao nhiêu tuần? (Mặc định: 2 tuần)"
   - "Team capacity mỗi sprint là bao nhiêu story points? (ví dụ: 20)"
   - "Ngày bắt đầu sprint 1?"
4. Allocate stories greedy by:
   - Priority (High → Medium → Low)
   - Respecting dependencies (a story's deps must be in an earlier or same sprint)
   - Not exceeding capacity per sprint
5. Show the plan to PO in chat as a table.
6. Ask: "Bạn muốn điều chỉnh gì không?"
7. After approval, save to `docs/sprints/SPRINT-PLAN-<YYYYMMDD>.md`.

## Sprint Plan template

```markdown
# Sprint {N} Plan

**Thời gian:** {start} → {end}
**Team capacity:** {N} story points
**Mục tiêu sprint:** {tự sinh từ stories chính}

## Stories trong sprint này

| Story | Mô tả | Points | Assignee | Status |
|-------|-------|--------|----------|--------|
| ...   | ...   | ...    | TBD      | Todo   |

## Tổng story points: {sum}

## Rủi ro & Lưu ý
- {risks based on dependencies / new tech}

---
```

## Ending
"Bạn có muốn /task-definer để breakdown story thành tasks cho dev không?"
