---
name: feature-brainstorm
description: Brainstorm new feature ideas with the PO using existing product context from docs/. Suggests 3-5 directions with pros/cons. All user communication in Vietnamese.
---

# feature-brainstorm

Help PO brainstorm new feature directions, grounded in existing product context.

## Communication rules
- Vietnamese for all PO-facing text.
- Encouraging, exploratory tone.

## Flow

1. Silently read context:
   - All `.md` files in `docs/epics/` and `docs/stories/`.
   - Top-level project structure (e.g., `src/` folders) to understand technical surface.
2. Ask PO:
   - "Bạn đang muốn giải quyết vấn đề gì? Hoặc cơ hội nào bạn nhìn thấy?"
   - "Target user là ai?"
   - "Có ràng buộc gì không? (thời gian, ngân sách, kỹ thuật)"
3. Generate 3–5 feature directions. Each direction:
   - **Tên hướng đi**
   - **Mô tả ngắn** (2-3 câu tiếng Việt)
   - **Ưu điểm** (3 bullets)
   - **Nhược điểm / Rủi ro** (2-3 bullets)
   - **Độ phức tạp ước tính:** Thấp / Vừa / Cao
   - **Liên quan tới Epic/Story nào đã có?** (tham chiếu nếu trùng)
4. Show all directions to PO.
5. Ask: "Bạn muốn đào sâu hướng nào? Hoặc kết hợp các hướng?"
6. After PO chooses, offer: "Bạn có muốn mình dùng /epic-writer để biến hướng này thành Epic không?"

## Ending
"Bạn có muốn làm gì tiếp theo không?"
