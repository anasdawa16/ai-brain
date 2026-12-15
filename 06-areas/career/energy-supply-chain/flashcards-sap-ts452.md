---
summary: Practical system-based flashcards for SAP S/4HANA Sourcing & Procurement (C_TS452_2601)
tags:
  - area
  - career
  - energy-supply-chain
  - flashcards/sap-ts452
updated: 2026-12-15
---

# SAP S/4HANA Sourcing & Procurement Flashcards (`C_TS452_2601`)

#flashcards/sap-ts452

Related: [[09-sap-s4hana-c-ts452-2601]] | [[study-plan]]

What is the organizational hierarchy in **SAP S/4HANA Materials Management / Procurement**? :: **Client → Company Code → Plant → Storage Location**, plus **Purchasing Organization** (assigned to Company Code and/or Plants) and **Purchasing Group** (buyer/team, independent of Company Code).
Trace the standard **Procure-to-Pay (P2P)** document flow and key accounting impact at Goods Receipt (GR) vs Invoice Receipt (IR). :: PR → RFQ/Quotation → PO → **Goods Receipt (MIGO / Fiori)**: Dr Inventory/Expense, Cr **GR/IR Clearing** → **Invoice Verification (MIRO / Fiori)**: Dr **GR/IR Clearing**, Cr Vendor (Business Partner) → Payment.
In S/4HANA, how do **Material Master** and **Business Partner (BP)** store data across org levels? :: **Material Master** splits into Client (Basic Data), Plant (Purchasing/MRP/Plant Stock), Storage Location, and Valuation Area (Company Code/Plant) views. **Business Partner** uses roles: `000000` General, `FLVN00` FI Vendor (Company Code), and `FLVN01` Purchasing Vendor (Purchasing Org).
Distinguish **Purchasing Info Record**, **Source List**, and **Outline Agreement (Contract vs Scheduling Agreement)**. :: **Info Record** links one Vendor + one Material (prices, lead time, conditions). **Source List** defines allowed/blocked/fixed sources for a Material+Plant over a validity period. **Contract** = longer-term agreement fulfilled via release POs; **Scheduling Agreement** = long-term agreement fulfilled directly via delivery schedule lines without separate POs.
Compare **Subcontracting**, **Consignment**, and **Stock Transport Order (STO)** in SAP S/4HANA. :: **Subcontracting (Item Cat `L`)**: send components to vendor, receive finished assembly back. **Consignment (Item Cat `K`)**: vendor-owned stock stored at your plant; liability arises only upon Goods Issue/consumption. **STO**: transfer stock between plants (one-step or two-step, intra-company or cross-company).
Compare **Moving Average Price (`V`)** vs **Standard Price (`S`)** in Material Valuation. :: **Moving Average (`V`)** updates material price dynamically after every GR/IR based on total value / total stock (typical for raw/purchased goods). **Standard Price (`S`)** keeps valuation constant; variances between PO/IR and standard cost post to a price-difference account (typical for finished/semi-finished goods).
What triggers **Three-Way Match Invoice Blocking** in SAP S/4HANA? :: Tolerance variances (price, quantity, schedule, order price quantity) or missing GR when comparing **Purchase Order ↔ Goods Receipt ↔ Supplier Invoice**, plus quality inspection locks or manual blocks.
What is the **Clean Core** principle in SAP S/4HANA Cloud Private Edition & **SAP Fiori UX**? :: Keep standard SAP core unmodified (avoid custom Z-code inside core tables/processes; use standard configuration/SPRO, key-user extensibility, or side-by-side BTP) and execute daily procurement workflows via role-based **SAP Fiori Launchpad** apps.
