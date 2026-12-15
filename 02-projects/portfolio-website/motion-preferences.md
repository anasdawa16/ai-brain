---
summary: Portfolio site motion rules from the user's review of the real build
tags:
  - project
  - portfolio
  - motion
updated: 2026-10-30
---

# Site Motion Preferences

Migrated from Claude local memory (`site-motion-preferences.md`, modified `2026-10-30`).
Related: [[overview]]

## Rules
- On the real portfolio site, do **not** add visible Replay buttons.
- Each section's entrance animation replays automatically every time the section scrolls into view.
- The globe intro plays on every load of the website, not once per session, and only deep links to a section skip it.
- The header stays fixed while scrolling.
- Do not use a stacked-sheet transition between whole sections; the user rejected it.

## Why & How to Apply
- **Why:** Motion should feel alive on scroll, without manual controls.
- **How to apply:** Use `replayOnView` from `src/lib/motion.ts` for every newly ported section, and leave out the canvas boards' Replay buttons. Note: these rules were written for the scroll version; for the ArcGIS Pro workspace rebuild, the globe intro and no-Replay rules still hold.
