---
name: job-application
description: >-
  Evaluate job postings against Muhammad Anas's criteria, tailor CVs and cover letters from master-cv.md, save deliverables into C:\Users\nassb\Downloads\Lamaran Kerja, and update the application tracker.
---

# Job Application, Discovery & Outreach Workflow

Use this skill whenever the user asks to discover/scrape jobs, evaluate scraped jobs, match roles, tailor a CV/resume or cover letter, draft cold outreach emails, or log a job application.

## Token-Efficient Context Loading
1. Read `C:\Users\nassb\Documents\ai-brain\01-profile\master-cv.md` instead of parsing binary `.docx`/`.pdf` files on every task.
2. Read `C:\Users\nassb\Documents\ai-brain\06-areas\career\job-criteria.md` for role filters, experience (~2 YoE), geographies, sources, and the Firecrawl Alexandria prompt.
3. Read `C:\Users\nassb\Documents\ai-brain\06-areas\career\applications-tracker.md` to avoid duplicate applications and stay consistent with folder naming.
4. Only read specific project notes in `02-projects/` if extra technical detail is needed for a targeted role.

## 3-Stage Execution Workflow

### Stage 1 — Job Discovery (Wait for User Selection)
1. Read and follow `alexandria.firecrawl.dev/go/jobtools` using Firecrawl MCP tools (`jobs_search`, `alexandria_library_search`, `alexandria_library_read`, `firecrawl_search`, `firecrawl_scrape`).
2. Search across LinkedIn, Indeed, Glints, company websites, Workday, campus job portals, and campus career centers.
   - **Query Optimization Tip (`jobs_search`):** `jobs_search` matches job titles strictly word-for-word. Always split searches into short 2–3 word role-title queries separated by uppercase `OR` (e.g., `"GIS Analyst OR Urban Planner"`, `"Research Associate OR Data Analyst"`) without skills, tools, or industry keywords inside the title query.
3. Filter against `master-cv.md` and `job-criteria.md`: ~2 YoE (intern, entry-level, graduate programs, research opportunities) in Indonesia, Remote, or International with visa/work sponsorship.
4. Present the **5 newest** matching jobs (with posting date, source, location/sponsorship note, and why it fits) and **wait** for the user to decide which role(s) to apply for before tailoring any CV.

### Stage 2 — CV Tailoring & Tracking
- **Local Output Folder:** `C:\Users\nassb\Downloads\Lamaran Kerja\<CompanyName>\`
- **Base Templates (when producing `.docx`):**
  - General / Spatial / Infrastructure / Consulting: `C:\Users\nassb\Downloads\Lamaran Kerja\1. UMUM\CV_Muhammad_Anas_General_v3.docx`
  - Energy / Resources focus: `C:\Users\nassb\Downloads\Lamaran Kerja\1. UMUM\CV_Muhammad_Anas_Energy_B_Template.docx`
- **Naming Convention:** `CV_Muhammad_Anas_<Company>_<Role>.docx` (and `.pdf` if exported), or `Cover_Letter_<Company>_<Role>_Muhammad_Anas.docx`.
- After generating tailored materials, append/update the entry in `C:\Users\nassb\Documents\ai-brain\06-areas\career\applications-tracker.md`.

### Stage 3 — Cold Email Outreach
1. Use Firecrawl `people_company_search` / `people_company_enrich` (or `firecrawl_search`) to identify impactful contacts for the target role (HR/talent acquisition, recruiter, or the hiring/user manager).
2. Draft a concise, personalized cold email structured around:
   - Mentioning following them / their work (e.g., on LinkedIn),
   - Referencing the specific application submitted,
   - Highlighting 1–2 relevant, verified achievements from `master-cv.md`, and
   - A polite, low-friction call to action.

## Strict Privacy & Authenticity Rules
- **Never** read, copy, or commit PII/identity files (`KTP*`, `KK*`, `NPWP*`, `BPJS*`, `Ijazah*`, `TTD.png`) from `C:\Users\nassb\Downloads\Lamaran Kerja\1. UMUM\` or `PNS\` into the Obsidian AI Brain or Git.
- **Never** invent experience, metrics, job titles, or tools. Every bullet must remain verifiable against `master-cv.md` or `02-projects/`.
- Keep tailored CVs concise, ATS-friendly, and aligned with the target job's terminology while preserving factual accuracy.
