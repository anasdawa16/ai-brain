---
summary: Target job criteria, domain priorities, and job-scraper automation prompt reference
tags:
  - area
  - career
  - job-search
updated: 2026-12-15
---

# Job Criteria & Scraper Rules

Related: [[master-cv]] | [[applications-tracker]]

## Target Roles, Experience & Geographies
- **Experience Level:** ~2 YoE — Intern, Entry Level, Graduate programs, and Research opportunities.
- **Primary Domains:** Infrastructure, Energy, Natural Resources, Urban & Regional Planning, GIS / Spatial Data Analysis.
- **Target Roles:** Land Management, Project Coordination / Project Support, Spatial / GIS Analyst, Infrastructure Planning, Supply Chain & Value Chain Analysis, Consulting / Advisory.
- **Target Geographies:** Indonesia (Bandung, Jakarta, regional/field-based), Remote, or International with visa/work sponsorship.
- **Target Sources:** LinkedIn, Indeed, Glints, company career websites, Workday, campus job portals, and campus career centers.

## Screening & Matching Rules
- Prioritize roles leveraging field operations + GIS/spatial analytics + multi-stakeholder coordination (government, BUMN, consulting, energy/resources, infrastructure).
- Flag required certifications, language requirements, and closing deadlines clearly.
- Cross-check [[applications-tracker]] before flagging a company so previously applied or rejected tracks are noted.

## Job Scraper Automation Prompt (Single Source of Truth)
- **Tooling Reference:** `alexandria.firecrawl.dev/go/jobtools` (Firecrawl Alexandria & Firecrawl MCP tools).

> Run a firecrawl alexandria for looking a job suit my cv, find the newest or recent job for me who has 2yoe and looking for intern, entry level, and graduate job,
>
> use alexandria tools or something else in firecrawl too look up for a job and research opportunity in linkedin, indeed, glints, company website, workday, campus job portal, campus career center and pick 5 newest job in indonesia, remote, or international job that the company can sponsor employe
>
> then after u give me, i will decide wheter job i wanna apply, after that im gonna ask u to tailor my cv into specific those job, afterwards u have to give me a cold email to people who have strong impact or handle to the job i applied, can be HR or the user manager etc, the cold email is containing structure im following them could be on linkedin etc
>
> read this and follow alexandria.firecrawl.dev/go/jobtools

### 3-Step Output Contract
1. **Pick 5 Newest Matching Jobs:** Present the 5 newest matching roles first and **wait** for the user to choose which ones to apply for.
2. **Tailor CV:** Generate tailored CV (and cover letter if needed) into `C:\Users\nassb\Downloads\Lamaran Kerja\<CompanyName>\` and log in [[applications-tracker]].
3. **Cold Email Outreach:** Identify impactful contacts (HR, recruiter, or hiring/user manager) and draft a personalized cold email mentioning following them (e.g., on LinkedIn) and referencing the submitted application.
