---
name: gitlab-ui-sync
description: Two-way sync of UI code with internal GitLab. Common workflow is syncing GitHub → GitLab. All user communication in Vietnamese.
---

# gitlab-ui-sync

Two-way sync of UI code with the internal GitLab repo.

## Communication rules
- Vietnamese for all PO-facing text.
- Friendly, non-technical tone.

## First-run config check

1. Check `.po-config.json`. If missing or `setup_complete=false` OR `gitlab_ui.repo_url` empty:
   - Ask in Vietnamese: "Vui lòng dán link GitLab UI repo của bạn:"
   - Ask: "Tên nhánh chính? (Mặc định: main)"
   - Save into `.po-config.json` under `gitlab_ui`.
2. Also make sure `github` section is filled (needed for option 3). If empty, prompt for GitHub URL too.

## Main flow

> Bạn muốn làm gì?
> 1. Kéo code mới nhất từ GitLab về
> 2. Đẩy code lên GitLab nội bộ
> 3. **Đồng bộ từ GitHub sang GitLab** (phổ biến nhất — gợi ý làm)

### Option 1 — Pull from GitLab
- Ensure remote `gitlab` exists; if not: `git remote add gitlab <gitlab_ui.repo_url>`.
- `git pull gitlab <gitlab_ui.default_branch>`.
- Report updated files in Vietnamese.

### Option 2 — Push to GitLab
- Ask PO mô tả thay đổi (1-2 câu).
- `git add -A && git commit -m "chore(po): <desc>" && git push gitlab <gitlab_ui.default_branch>`.
- Report success.

### Option 3 — GitHub → GitLab sync (default suggestion)
1. `git pull origin <github.default_branch>` (from GitHub).
2. Ensure `gitlab` remote exists.
3. `git push gitlab <gitlab_ui.default_branch>`.
4. Report: "Đã đồng bộ X file từ GitHub sang GitLab thành công."

## Error handling
- Network → friendly Vietnamese message.
- Auth fail → ask PO to update Personal Access Token in GitLab settings.
- Conflicts → explain in Vietnamese, ask which version to keep.

## Ending
"Bạn có muốn làm gì tiếp theo không?"
