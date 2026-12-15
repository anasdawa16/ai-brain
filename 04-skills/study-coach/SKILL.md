---
name: study-coach
description: >-
  Convert local study PDFs/slides via markitdown, generate Feynman explanations, Obsidian Spaced Repetition flashcards (Question :: Answer), and NotebookLM briefs, and update study progress in 06-areas/career/energy-supply-chain/.
---

# Study Coach & Active Recall Workflow

Use this skill whenever the user wants to study a course module, convert lecture PDFs/slides into Obsidian notes, generate flashcards, or review weekly progress on the Energy Supply Chain study plan.

## Core Context
- **Master Plan & Schedule:** `C:\Users\nassb\Documents\ai-brain\06-areas\career\energy-supply-chain\study-plan.md`
- **Course Tracker:** `C:\Users\nassb\Documents\ai-brain\06-areas\career\energy-supply-chain\study-tracker.base` and `courses\*.md`
- **Knowledge Output Folder:** `C:\Users\nassb\Documents\ai-brain\03-knowledge\tools\` or topic subfolders.

## Token-Efficient Study Pipeline
1. **Convert Once (`markitdown`):** If the user provides a `.pdf`, `.docx`, or `.pptx`, convert it locally first with `markitdown "<input>" -o "<output.md>"` instead of parsing binary files repeatedly.
2. **Feynman Synthesis:** Produce a concise, plain-language explanation tying the concept directly to **Energy Supply Chain** or **GIS / Spatial Infrastructure** practice (avoid AI fluff; keep formulas and definitions exact).
3. **Obsidian Spaced Repetition Flashcards:** Append 5–10 high-yield active recall cards using `Question :: Answer` single-line or `?` multi-line format compatible with `st3v3nmw/obsidian-spaced-repetition`. Always tag flashcard notes with `#flashcards/<topic>` (default `#flashcards/energy-scm`) and append Energy Supply Chain cards to `C:\Users\nassb\Documents\ai-brain\06-areas\career\energy-supply-chain\flashcards-energy-scm.md` (or a dedicated topic deck note).
4. **NotebookLM Companion Brief:** When the material is dense (e.g., IEA/IRENA reports or system engineering lectures), output a clean source brief or suggest uploading the converted `.md` to Google NotebookLM for Audio Overview & Mind Map review.
5. **Update Progress:** Tick completed checkboxes (`- [x]`) or update the `status` frontmatter (`todo` -> `in_progress` -> `done`) in the relevant `courses/*.md` note when the user finishes a module.
