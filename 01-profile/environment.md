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
