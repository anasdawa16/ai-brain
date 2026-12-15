---
name: job-application
description: >-
  Evaluate job postings against Muhammad Anas's criteria, tailor CVs and cover letters from master-cv.md, save deliverables into C:\Users\nassb\Downloads\Lamaran Kerja, and update the application tracker.
---

# Job Application & CV Tailoring Workflow

Use this skill whenever the user asks to evaluate scraped jobs, match roles, tailor a CV/resume or cover letter, or log a job application.

## Token-Efficient Context Loading
1. Read `C:\Users\nassb\Documents\ai-brain\01-profile\master-cv.md` instead of parsing binary `.docx`/`.pdf` files on every task.
2. Read `C:\Users\nassb\Documents\ai-brain\06-areas\career\job-criteria.md` for role filters, preferences, and automation rules.
3. Read `C:\Users\nassb\Documents\ai-brain\06-areas\career\applications-tracker.md` to avoid duplicate applications and stay consistent with folder naming.
4. Only read specific project notes in `02-projects/` if extra technical detail is needed for a targeted role.

## Output & File Placement Rules
- **Local Output Folder:** `C:\Users\nassb\Downloads\Lamaran Kerja\<CompanyName>\`
- **Base Templates (when producing `.docx`):**
  - General / Spatial / Infrastructure / Consulting: `C:\Users\nassb\Downloads\Lamaran Kerja\1. UMUM\CV_Muhammad_Anas_General_v3.docx`
  - Energy / Resources focus: `C:\Users\nassb\Downloads\Lamaran Kerja\1. UMUM\CV_Muhammad_Anas_Energy_B_Template.docx`
- **Naming Convention:** `CV_Muhammad_Anas_<Company>_<Role>.docx` (and `.pdf` if exported), or `Cover_Letter_<Company>_<Role>_Muhammad_Anas.docx`.
- After generating tailored materials, append/update the entry in `C:\Users\nassb\Documents\ai-brain\06-areas\career\applications-tracker.md`.

## Strict Privacy & Authenticity Rules
- **Never** read, copy, or commit PII/identity files (`KTP*`, `KK*`, `NPWP*`, `BPJS*`, `Ijazah*`, `TTD.png`) from `C:\Users\nassb\Downloads\Lamaran Kerja\1. UMUM\` or `PNS\` into the Obsidian AI Brain or Git.
- **Never** invent experience, metrics, job titles, or tools. Every bullet must remain verifiable against `master-cv.md` or `02-projects/`.
- Keep tailored CVs concise, ATS-friendly, and aligned with the target job's terminology while preserving factual accuracy.
