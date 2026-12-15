---
summary: Studio Cilaki 45 — Peta Dasar RDTR Skala 1:5.000 WP Jambu (Kabupaten Semarang) overview, data paths, schema notes, and audit status
tags:
  - project
  - studio-cilaki-45
  - gis
  - rdtr
updated: 2026-12-15
---

# Studio Cilaki 45 — Peta Dasar RDTR WP Jambu (1:5.000)

Migrated from Antigravity session `a6aa65f9-ceaa-444e-a636-638f529e7934` (`2026-12-14`).
Related: [[GLOBAL-RULES]] | [[acuan-kerja-peta-dasar-rdtr]] | [[audit-bangunan-fasum-wp-jambu]]

## Project Scope
- **Project:** Peta Dasar RDTR Skala 1:5.000 — Studio Cilaki45, **WP Jambu** (Kabupaten Semarang).
- **Spatial Reference:** `WGS_1984_UTM_Zone_49S` (SRGI 2013: Datum Horizontal `WGS84`, Datum Vertikal `EGM2008`, Proyeksi UTM).
- **Tooling:** ArcGIS Pro MCP (`eng-mcp_arcgis-pro`) and Firecrawl (`firecrawl_parse`) for technical reference extraction.

## Local Data Paths
- **Main Building & POI GDB:** `C:\Users\nassb\Downloads\Studio Cilaki45\WP Jambu\JAMBU\RDTR_WP_JAMBU_BANGUNAN.gdb`
  - `BANGUNAN_FASUM_AR`: **12.906** polygons
  - `REF_POI_OSM_OVERTURE`: **471** points
- **Base Map & Toponym GDB:** `C:\Users\nassb\Downloads\Studio Cilaki45\WP Jambu\02 GDB_ SHP\3314_5K_PETA_DASAR_WPXII_JAMBU.gdb`
  - `TOPONIM_PT`: **291** points
- **Official BIG RBI 25K Reference:** `C:\Users\nassb\Downloads\Studio Cilaki45\2022_RBI25K_KAB_SEMARANG_KUGI50_20221231.gdb`
- **Reference PDFs:** `C:\Users\nassb\Downloads\Studio Cilaki45\WP Jambu\Dokumen Panduan Penggambaran dan Topologi\` (`Dokumen Panduan Penggambaran.pdf` 186 hal, `Dokumen Panduan Pengecekan Topologi.pdf` 39 hal, plus Spektek V3 27 hal).

## Key Schema Gotcha
- Feature class naming differs between **Spektek V3** (e.g. `06_TRANSPORTASI_LN`, `11_BANGUNAN FASUM_AR`, `13_PENUTUP_LAHAN_AR`) and **Panduan Pengecekan Topologi / Spektek V4-1** (e.g. `JaringanJalan`, `TapakBangunan`, `PenutupLahan`, `BadanJalan`, `TubuhAir`).
- Always verify the actual Geodatabase schema in `WP Jambu` before running automated topology or attribute validation.

## Current Audit Status & Next Steps
Read-only audit of `BANGUNAN_FASUM_AR` (12.906 polygons) found:
- **10** RBI 25K `PEMERINTAHAN_PT_25K` / `KANTORPOS_PT_25K` points still marked `Bangunan Permukiman`.
- **47** non-residential buildings with empty `TOPONIM`.
- **83** `REF_POI_OSM_OVERTURE` candidates (≤ 15 m) not yet absorbed (`jauh>10m`, `confidence_rendah`, etc. — note: filter out false categories like `Gorden rumah sakit` on `OBJECTID 109`).
- **135** `TOPONIM_PT` points (≤ 15 m) not yet mapped into `BANGUNAN_FASUM_AR`.
- **241** large-roof buildings (`>= 500 m²`, up to `6.740,7 m²`) still marked `Bangunan Permukiman` (1.581 total `>= 250 m²`).

### Next Actions
1. Apply clearly valid local candidates (RBI 25K government/post offices, schools, mosques, validated `dist = 0 m` POIs).
2. Create temporary `QC_KANDIDAT_CEK` layer in ArcGIS Pro combining the 47 empty-`TOPONIM` non-permukiman, 83 `REF_POI_OSM_OVERTURE`, 10 RBI 25K points, and 241 `>= 500 m²` polygons for verification via Google Maps / Street View, DAPODIK, or SIMAS Kemenag.
3. Sync cleaned non-residential `BANGUNAN_FASUM_AR` records with `TOPONIM_PT` per Spektek V4.
