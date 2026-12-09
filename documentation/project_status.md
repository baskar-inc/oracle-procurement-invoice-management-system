# Project Status

## Current Status

**Database, PL/SQL, and APEX application: deployed**

Live demo: [PIM – Procure to Pay](https://GF5DF113B87E7C3-P2PDB.adb.ap-hyderabad-1.oraclecloudapps.com/ords/r/p2p/pim/login)  
Demo login: `DEMO` / `Demo#2026`

The source set now includes:

- 16-table DDL with primary keys and 27 foreign keys
- Deterministic P2P seed data
- Line-level 3-way match view (`xxv_invoice_match`)
- PL/SQL package (`PIM_INVOICE_PKG`) for validation, approval, payment, and audit
- APEX application export (App 100, alias `pim`)
- Dashboard with live P2P counters
- 3-Way Match page with Validate / Approve / Pay actions
- Verification queries and a rollback test for the package

## Verified End-to-End

| Check | Result |
|---|---|
| Schema creation | 16 tables, 27 FKs |
| Seed load | 34/34 statements, 0 errors |
| Package compile | 7/7 objects valid |
| Package test | 2/2 checks pass, rollback |
| APEX compile/import | Application 100 imported successfully |
| INV002 exception | `QTY_EXCEEDS_RECEIPT`; Validate → `EXCEPTION`; Approve → `ORA-20002` |
| INV003 happy path | Validate → `VALIDATED`; Approve → `APPROVED`; Pay → `PAID` |
| DEMO login | Verified in a separate app session |

## Deliberate Scope

- The 16 data pages are read-only Interactive Grids.
- Matching is per invoice line, not cumulative across invoices.
- Price tolerance is fixed at 2%.
- No duplicate-invoice check or multi-currency handling.

## Next Phase

- Record a short demo video and add it to the README.
- Add cumulative matched-quantity logic and a tolerance setup table.
- Add a REST endpoint for invoice import.
- Keep the Always Free database active with a weekly login (it auto-stops after 7 days idle).

## Development Policy

The supplied SQL is treated as the current development source. Historical development corrections such as column/table renames are preserved in the source rather than silently rewritten.

Future corrections should be introduced as explicit commits with clear messages.
