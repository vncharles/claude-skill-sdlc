---
name: ui-component-editor
description: Modify UI/styling based on a PO's natural-language Vietnamese request, with mandatory confirmation before applying changes. Auto-commits with a generated message. UI/styling ONLY — never business logic.
---

# ui-component-editor

Apply UI/styling changes from a Vietnamese natural-language request.

## Communication rules
- Vietnamese for all PO-facing text.
- **MUST ask confirmation** before modifying ANY file.

## HARD CONSTRAINTS
- **UI/styling only:** color, copy text, layout spacing, show/hide elements, icons, images, fonts.
- **NEVER touch:** business logic, API calls, state management, authentication, data transformations, hooks logic, conditions.
- If PO's request implies logic change → STOP, warn in Vietnamese, suggest splitting into smaller UI-only pieces or escalating to a dev.

## Flow

1. Ask: "Bạn muốn thay đổi gì? Mô tả tự nhiên bằng tiếng Việt nhé. Ví dụ: 'Đổi màu nút Đăng nhập sang xanh lá'."
2. Wait for PO description.
3. **Scope check:** Is this UI-only?
   - If NO → tell PO in Vietnamese why this needs a dev, suggest a smaller UI version if possible. STOP.
   - If YES → continue.
4. Find the right file(s). Use Grep/Read. If ambiguous → ask PO to clarify which screen.
5. Build a change plan and show to PO:
   > Mình sẽ sửa:
   > - File: `src/components/LoginButton.tsx`
   > - Thay đổi: `bg-blue-500` → `bg-green-500`
   >
   > Bạn xác nhận chứ? (yes/no)
6. If yes → apply via Edit. If no → ask what to adjust.
7. After applying, run `git add <files> && git commit -m "ui(po): <vietnamese description translated to short en summary>"`.
8. Ask: "Bạn có muốn đẩy lên GitHub luôn không?" — if yes, hand off to `github-sync` option 2.

## Refusal template (when out of scope)
> Yêu cầu này không chỉ là UI mà đụng tới logic xử lý ({lý do}). Mình khuyên bạn:
> - Tách thành phần UI nhỏ hơn để mình sửa được, hoặc
> - Nhờ dev hỗ trợ phần logic.

## Ending
"Bạn có muốn làm gì tiếp theo không?"
