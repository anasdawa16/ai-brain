---
summary: Local Windows environment, active agent harnesses, and connected tooling
tags:
  - profile
  - environment
updated: 2026-12-15
---

# Local Environment & Tooling

- **OS:** Windows (PowerShell 5.1)
- **AI Brain Vault:** `C:\Users\nassb\Documents\ai-brain`
- **GitHub Account:** `anasdawa16` (`https://github.com/anasdawa16/ai-brain.git`)
- **Netlify CLI:** Logged in (`anasdawaa` site)
- **Document-to-Markdown CLI (`uv` + `markitdown`):** Installed globally via `uv tool install --python 3.12 "markitdown[all]"`; use `markitdown <file.pdf|docx|pptx|xlsx> -o <out.md>` to convert local documents once into Markdown instead of re-reading binaries.

## Linked Agent Harnesses
Managed via [setup-links.ps1](../scripts/setup-links.ps1):
- **Antigravity:**
  - `C:\Users\nassb\.gemini\GEMINI.md` -> `00-core\GLOBAL-RULES.md`
  - `C:\Users\nassb\.gemini\config\rules\GLOBAL-RULES.md` -> `00-core\GLOBAL-RULES.md`
  - `C:\Users\nassb\.gemini\config\rules\MEMORY-INDEX.md` -> `00-core\MEMORY-INDEX.md`
  - `C:\Users\nassb\.gemini\config\skills` -> Junction to `04-skills`
- **Claude Code:**
  - `C:\Users\nassb\.claude\CLAUDE.md` -> `00-core\GLOBAL-RULES.md`
  - `C:\Users\nassb\.claude\skills` -> Junction to `04-skills`
- **Codex:**
  - `C:\Users\nassb\.codex\AGENTS.md` -> `00-core\GLOBAL-RULES.md`
  - `C:\Users\nassb\.codex\skills\<skill-name>` -> Per-skill junctions from `04-skills\*` (preserving `.system` and existing built-in/custom folders like `frontend-slides`)

## Google Drive Asset Storage (Satu Pintu)
- **Google Drive Account (Work & Study):** `carelombok2024@gmail.com`
  - Note for Antigravity `gdrive` plugin CLI: `anasdawa16@gmail.com` is the default connected account, so always pass `AGY_ACCOUNT=carelombok2024@gmail.com` when accessing work/study Drive files via CLI.
- **Local Mount (Google Drive for Desktop):** `G:\My Drive`
  - `G:\My Drive\1. Work`
  - `G:\My Drive\2. Bachelor`
  - `G:\My Drive\3. Dokumentasi`
- **Separation Rule:**
  - **Obsidian AI Brain** (`C:\Users\nassb\Documents\ai-brain`) holds Markdown context, decisions, and pointers.
  - **`G:\My Drive`** holds heavy assets and archives (PDFs, maps, slides, photos).
  - Active ArcGIS `.gdb` databases and Git code repositories stay on local `C:\` disk to avoid sync locks.
- **Career & Tailored CV Output:** `C:\Users\nassb\Downloads\Lamaran Kerja` (local only; never commit to Git due to identity/PII documents in `1. UMUM\`).
