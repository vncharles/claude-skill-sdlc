---
name: github-sync
description: Two-way sync with GitHub Lovable repository. Use when the user wants to pull latest code, push changes, or check status of the GitHub repo. All user communication in Vietnamese.
---

# github-sync

Two-way sync with the GitHub Lovable repository.

## Communication rules

- ALL user-facing messages MUST be in Vietnamese (friendly, non-technical tone).
- Internal reasoning/instructions stay in English.
- NEVER expose raw git error messages — translate them into plain Vietnamese.

## First-run config check (REQUIRED before any git action)

1. Check whether `.po-config.json` exists in the current working directory.
2. If it does NOT exist OR `setup_complete` is `false`:
   - Greet the PO in Vietnamese, explain you need to set up the GitHub link once.
   - Ask: "Vui lòng dán link GitHub repo của bạn (ví dụ: https://github.com/username/repo):"
   - Ask: "Tên nhánh chính là gì? (Mặc định: main)"
   - Create or update `.po-config.json` with this shape:
     ```json
     {
       "github": { "repo_url": "<value>", "default_branch": "<value>" },
       "gitlab_ui": { "repo_url": "", "default_branch": "main" },
       "gitlab_docs": { "repo_url": "", "default_branch": "main" },
       "setup_complete": true
     }
     ```
   - Confirm: "Đã lưu cấu hình. Bắt đầu thôi nhé!"
3. If config exists and `setup_complete` is true, read it silently and continue.

## Main flow

After config, ask the PO:

> Bạn muốn làm gì hôm nay?
> 1. Kéo code mới nhất về (pull)
> 2. Đẩy thay đổi của bạn lên GitHub (push)
> 3. Kiểm tra xem có gì thay đổi không

### Option 1 — Pull
- Run `git pull origin <default_branch>`.
- After success, list updated files (from `git diff --name-only HEAD@{1} HEAD`).
- Report: "Đã kéo về X file mới: ..." in Vietnamese.

### Option 2 — Push
- Run `git status` to see changed files.
- Show the PO the list of changed files in Vietnamese.
- Ask: "Bạn mô tả ngắn gọn thay đổi này nhé (1–2 câu tiếng Việt):"
- Use the description to build a commit message: `chore(po): <description>`.
- Run `git add -A && git commit -m "<message>" && git push origin <default_branch>`.
- Report success in Vietnamese with the commit message used.

### Option 3 — Status
- Run `git status` and `git log --oneline -5`.
- Translate output into Vietnamese (e.g., "Bạn đang có 3 file chưa lưu", "5 commit gần nhất: …").

## Error handling

- Network error → "Có vẻ máy bạn đang mất mạng. Bạn kiểm tra lại WiFi giúp mình nhé."
- Auth failed (401/403) → "Token GitHub không đúng. Bạn vào https://github.com/settings/tokens tạo lại token và cập nhật giúp mình."
- Merge conflict → Explain in Vietnamese which files conflict, then ask which version PO wants to keep (theirs vs incoming) — do NOT resolve silently.
- Wrong repo URL → Suggest running config update: "Nói với mình 'đổi link GitHub sang ...' để cập nhật."

## Config update shortcut

If the PO says "đổi link GitHub sang <url>" (or similar), update `.po-config.json` directly and confirm.

## Ending

Always end with: "Bạn có muốn làm gì tiếp theo không?"
