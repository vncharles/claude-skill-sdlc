---
name: gitlab-docs-sync
description: Two-way sync of Markdown documentation with the GitLab docs repository. Auto-detects new/modified .md files under docs/. All user communication in Vietnamese.
---

# gitlab-docs-sync

Sync Markdown documentation with the GitLab docs repo.

## Communication rules
- Vietnamese for all PO-facing text.

## First-run config check
1. Check `.po-config.json`. If `gitlab_docs.repo_url` empty:
   - Ask: "Vui lòng dán link GitLab Docs repo của bạn:"
   - Ask: "Tên nhánh chính? (Mặc định: main)"
   - Save into `.po-config.json`.

## Local docs structure (auto-create if missing)
```
docs/
├── epics/
├── stories/
├── sprints/
└── tasks/
```
On first run, create these folders silently if they don't exist.

## Main flow

> Bạn muốn làm gì?
> 1. Lấy tài liệu mới nhất về từ GitLab
> 2. Lưu tài liệu vừa tạo lên GitLab

### Option 1 — Pull docs
- Pull from GitLab docs remote.
- Report which `.md` files were added/updated.

### Option 2 — Push docs
1. Detect new/modified `.md` files under `docs/` via `git status -- docs/`.
2. Show the PO the list in Vietnamese: "Mình sẽ đẩy các tài liệu sau lên GitLab:"
3. Ask PO confirm: "Bạn xác nhận đẩy lên chứ? (yes/no)"
4. If yes, build commit message auto: `docs: add/update <file1>, <file2>` (max 5 files, summarize rest as "+N file khác").
5. `git add docs/ && git commit -m "<msg>" && git push gitlab-docs <branch>`.
6. Report success.

## Error handling
- Same Vietnamese-friendly approach as github-sync.

## Ending
"Bạn có muốn làm gì tiếp theo không?"
