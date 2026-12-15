---
summary: Always-on global rules and AI Brain entry point shared across Antigravity, Claude Code, and Codex
tags:
  - core
  - rules
updated: 2026-12-15
---

# Global AI Rules

**Single Source of Truth:** `C:\Users\nassb\Documents\ai-brain`

## 1. Progressive Disclosure (Context Hygiene)
- Do **not** auto-load the entire vault into context.
- Read [MEMORY-INDEX.md](C:/Users/nassb/Documents/ai-brain/00-core/MEMORY-INDEX.md) (`[[MEMORY-INDEX]]`) to see what notes exist, then read specific files in `01-profile/`, `02-projects/`, or `03-knowledge/` only when relevant to the current task.

## 2. Plan Before Executing
- For new builds, do **not** jump straight into code.
- Gather context with clarifying questions, propose a staged plan, and explicitly name the skills, MCPs, or connectors needed before executing.
- Get user approval on the plan, then work stage by stage with a review between stages.
- Avoid generic AI-looking output ("AI slop"); prioritize authentic data, real maps/assets, and verified facts.
- See [portfolio-website/overview.md](C:/Users/nassb/Documents/ai-brain/02-projects/portfolio-website/overview.md) (`[[overview]]`).

## 3. Memory & Vault Hygiene
- Save durable decisions, preferences, architectural notes, and recurring gotchas into the appropriate folder in `C:\Users\nassb\Documents\ai-brain` and update `00-core/MEMORY-INDEX.md`.
- Keep `00-core/` concise so always-on context stays small across all harnesses.
- **Never** store API keys, passwords, tokens, credentials, or `.env` secrets inside the vault.

## 4. Environment Notes
- Primary OS: Windows (PowerShell 5.1 — avoid `&&` / `||`, use `;` and check `$LASTEXITCODE`).
- Keep existing comments and docstrings intact unless changes require updating them.
