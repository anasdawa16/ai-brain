---
summary: Muhammad Anas's English portfolio site rebuilt as an ArcGIS Pro-style single-screen workspace using real Google Drive data
tags:
  - project
  - portfolio
  - gis
updated: 2026-11-28
---

# Portfolio Website Project

Migrated from Claude local memory (`portfolio-website-project.md`, modified `2026-11-28`).
Related: [[GLOBAL-RULES]] | [[motion-preferences]]

## Core Overview
- **Local Repo:** `C:\Users\nassb\Documents\portfolio-site`
- **Stack:** Astro + TypeScript, MapLibre + CARTO vector tiles, Netlify Forms, GeoJSON first, PostGIS optional and last.
- **Purpose:** English portfolio site for personal branding and job hunting.
- **Version 1:** Nine scroll sections (nudge-folio style) built to Stage 4 on branch `main`.
- **Rebuild Direction (since 2026-11-16):** App-like site modelled on `https://carterogunsola.com/lab`, laid out like ArcGIS Pro. Approved plan at `C:\Users\nassb\.claude\plans\atomic-growing-brooks.md`, stages 0 to 7, work on branch `workspace-rebuild`.

## Approved Design & Content Decisions
- Single-screen workspace on desktop (ribbon, Contents pane, map view, detail pane, attribute table, status bar, command palette), stacked view on phones.
- Dark theme by default with a light toggle (`sun/moon` switch).
- All of Drive folders `1. Work` and `2. Bachelor` used, split per activity.
- Shell mockup on canvas (`https://claude.ai/artifact/SoaEAtQaN6RdTQn9LEeTmb`) approved before building.
- New site replaces `anasdawaa.netlify.app` only after a deploy preview is approved.
- **Phone number rule:** No phone number in the site's own text; the downloadable CV PDF keeps it (user's final choice on `2026-11-20` after going back and forth).
- English only, no CMS.

## Stage Progress & Findings
- **Stage 0 (Drive inventory):** Done (`docs/drive-inventory.md` in the repo).
  - Thesis area is **DAS Cisanggarung** (Kuningan, Cirebon, Brebes), not Bandung.
  - `Studio Proses` = Cirebon 2023; `Studio Kota` = Majalengka 2024; `Studio Wilayah` = Garut 2024.
  - `Studio Cilaki` folder is empty.
  - Large Drive files cannot be pulled through the connector, so chosen files must be on the local machine.
- **Stage 1 (Mockup):** Approved on `2026-11-17` after 8 revisions (canvas page `"Workspace v2"`; sources in `docs/mockup-shell/`).
  - Institution logos as plain map symbols (white disc only behind the ITB logo).
  - Labels show role for work and project name for projects.
  - Groningen placed at Nusa Lembongan and NUS at Jakarta.
  - Sun/moon theme switch; no `"Open to opportunities"` badge.
  - City labels and main roads appear by zoom; a link button per activity; Segoe UI in the Project backstage.
- **Stage 2 (Astro port, commit `eee136c`, `2026-11-19`):** Ported the whole mockup to Astro:
  - `src/data/workspace.ts`
  - `src/lib/ws-render.ts` (shared server/browser HTML)
  - `src/scripts/workspace.ts`
  - `src/scripts/ws-map.ts` (MapLibre + CARTO with OSM/CARTO attribution)
  - Map sheets in `public/maps/`.
- **Stage 6 (PostGIS, started `2026-11-28`):**
  - Supabase project `portfolio-gis` (ref `bqrdxzxlpqezfkjvyivv`, Singapore, free) with PostGIS 3.3.7 and a private `gis` schema (table `gis.layers`); SQL kept in the repo under `db/`.
  - PostGIS is a build-time pipeline only; the live site reads static GeoJSON.
  - Status: Waiting for the user to name the filtered ArcGIS Pro layers per project.

## Hosting & Deployment Facts (`2026-11-20`)
- **Live URL:** `https://anasdawaa.dev` (Netlify site `anasdawaa`, id `208da40d-89d7-4f82-ae36-74555f89d23d`).
- **GitHub Repo:** `anasdawa16/Portfolio` (`main` commit `93a40bd` on top of the old Vite site's history; `docs/` left out because it names teammates and Drive folders, plus a `netlify.toml` with `NODE_VERSION 22`).
- **Release workflow:** Production builds from GitHub repo `anasdawa16/Portfolio`, so going live means pushing to that repo (a CLI `--prod` deploy would be overwritten by the next push). The local repo's `main` was fast-forwarded to the same code; it has no remote and a different history from GitHub, so later releases are done by copying the tree into a fresh clone of the GitHub repo and committing there.
- **Netlify CLI:** Logged in on this machine.
  - First draft deploy of rebuild: `https://6affaae276de174a8024c23b--anasdawaa.netlify.app`
  - Second draft (with `contact` form detected: `message`, `email`, honeypot): `https://6affac50c074e6949f28b66c--anasdawaa.netlify.app`

## Why & How to Apply
- **Why:** Avoid generic AI-looking output; real maps and data from the user's own work are the differentiator.
- **Workflow:** Follow [[GLOBAL-RULES]] (plan before executing) and stop for review after every stage.
- **Motion:** Motion rules in [[motion-preferences]] were written for the scroll version; the globe intro and no-Replay rules still hold.
- **Curation rule:** Only the user's own work is shown as theirs; no finance, attendance, letters, other people's data, or other people's thesis folders.
