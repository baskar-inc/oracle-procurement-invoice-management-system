# Oracle Procurement & Invoice Management System

A working Procure-to-Pay (P2P) portfolio project built on **Oracle Autonomous Database** and **Oracle APEX**. It models the full procurement chain — requisition → purchase order → receipt → supplier invoice → 3-way match → approval → payment — with the business rules enforced in PL/SQL, not just in the UI.

**Live demo:** [PIM – Procure to Pay](https://GF5DF113B87E7C3-P2PDB.adb.ap-hyderabad-1.oraclecloudapps.com/ords/r/p2p/pim/login)
**Demo login:** `DEMO` / `Demo#2026`

[![Keep ADB alive](https://github.com/baskar-inc/oracle-procurement-invoice-management-system/actions/workflows/keep-alive.yml/badge.svg)](https://github.com/baskar-inc/oracle-procurement-invoice-management-system/actions/workflows/keep-alive.yml)

> The demo is public and writable by design, so visitors can press Validate / Approve / Pay. If the data has been changed, reset it with `plsql/reset_demo.sql`.

### Keeping the demo online

Oracle stops Always Free databases after 7 days without activity. A GitHub Actions workflow (`.github/workflows/keep-alive.yml`) opens the public APEX login page daily, which runs SQL and resets that timer. See [`ops/README.md`](ops/README.md) for how it works, optional WhatsApp alerts, and what to do if the database is ever stopped.

---

## Screenshots

**Dashboard — live counts from the P2P tables**

![PIM dashboard](docs/screenshots/dashboard.png)

**3-Way Match — INV002 blocked by a quantity exception**

![3-Way Match page](docs/screenshots/three-way-match.png)

---

## Business Flow

```text
Requisition → Approval → Purchase Order → Receipt
                                              ↓
                                     Supplier Invoice
                                              ↓
                                       3-Way Match
                                              ↓
                              Validate → Approve → Pay
                                              ↓
                                   Approval + Audit History
```

The 3-way match compares three records for every invoice line:

1. **Invoice line** — quantity and unit price billed by the supplier
2. **Receipt line** — quantity actually accepted into inventory
3. **PO line** — quantity ordered and agreed price

---

## 3-Way Match Logic

`xxv_invoice_match` is a SQL view that classifies every invoice line:

| Line status | Rule |
|---|---|
| `MATCHED` | Invoiced qty ≤ received qty **and** price is within 2% of PO price |
| `QTY_EXCEEDS_RECEIPT` | Invoiced qty > accepted received qty |
| `PRICE_VARIANCE` | Invoice unit price differs from PO price by more than 2% |
| `NO_PO_LINE` | Invoice line is not linked to a PO line |

An invoice passes only when **every** line is `MATCHED`. The 2% tolerance is a fixed rule in the view; the next step would be a tolerance setup table.

### Invoice rules enforced by `PIM_INVOICE_PKG`

| Action | Rule | Failure |
|---|---|---|
| **Validate** | Invoice is not already `APPROVED`, `PAID`, or `CANCELLED`; runs 3-way match | `ORA-20006` |
| **Approve** | `VALIDATION_STATUS = 'MATCHED'` and invoice is `VALIDATED` | `ORA-20002` / `ORA-20003` |
| **Pay** | Invoice is `APPROVED` and has an outstanding balance | `ORA-20004` / `ORA-20005` |

Every action writes to `xxaudit_history`; approvals also write to `xxapproval_history`. The package raises application errors, so the same rules would apply to a REST endpoint or batch job — not only to the APEX buttons.

---

## Data Model

16 tables, 26 foreign keys, master data plus transactional headers and lines:

| Group | Tables |
|---|---|
| Organization | `xxdepartments`, `xxemployees` |
| Supplier master | `xxsuppliers`, `xxsupplier_sites`, `xxitems` |
| Procurement | `xxrequisitions`, `xxrequisition_lines`, `xxpurchase_order`, `xxpo_lines` |
| Receiving | `xxreceipts`, `xxreceipt_lines` |
| Accounts payable | `xxinvoices`, `xxinvoice_lines`, `xxpayments` |
| Controls | `xxapproval_history`, `xxaudit_history` |

Key relationships:

- Supplier → supplier sites → purchase orders / invoices
- Requisition → requisition lines → PO lines
- PO line → receipt lines → invoice lines
- Invoice → invoice lines / payments
- Every transaction → approval and audit history

**Entity-relationship diagram**

![P2P entity-relationship diagram](docs/er_diagram.png)

The diagram source is in [`docs/er_diagram.mmd`](docs/er_diagram.mmd).

---

## Implementation

| Layer | Technology |
|---|---|
| Database | Oracle Autonomous Database 23ai, Always Free |
| UI | Oracle APEX 26.2.1, Universal Theme |
| Business logic | PL/SQL package, view, sequences |
| Authentication | APEX Accounts (application login page) |
| Source control | Git / GitHub |

The APEX application (`apex/f100.sql`) contains 18 pages:

- **Page 1 — Dashboard:** four live counters (open requisitions, POs awaiting receipt, open invoices, match exceptions)
- **Pages 2–17:** read-only Interactive Grids over the 16 tables
- **Page 18 — 3-Way Match:** invoice selector, exception-first ordering, and Validate / Approve / Pay buttons wired to `PIM_INVOICE_PKG`

The table pages are deliberately read-only: the project focuses on the matching and approval workflow, not on building 16 CRUD forms. The transactional behaviour is concentrated on page 18, where it can be demonstrated end to end.

---

## Project Structure

```text
database/
├── ddl/                  # 16-table DDL + 26 foreign keys
├── seed/                 # deterministic P2P sample data
└── verification/         # reconciliation and integrity queries

plsql/
├── pim_invoice_pkg.sql   # match view, sequences, validation/approval/payment package
├── test_package.sql      # self-contained test block (rolls back)
└── reset_demo.sql        # restore the interview demo state

apex/
├── f100.sql              # APEX application export (App 100, alias PIM)
└── APP_SPEC.md           # as-built notes, demo script, known simplifications

docs/
├── er_diagram.png
├── er_diagram.mmd
└── screenshots/

legacy/source/            # early SQL drafts, kept for history
```

---

## Run It Yourself

**Prerequisites:** Oracle Database 19c+ (23ai Free or Autonomous Database) and an APEX workspace.

Run in this order as the parsing schema (`WKSP_P2P` on ADB):

```sql
-- 1. Schema
@database/ddl/01_create_tables.sql
@database/ddl/02_constraints.sql

-- 2. Data
@database/seed/03_seed_p2p.sql

-- 3. PL/SQL layer
@plsql/pim_invoice_pkg.sql
@plsql/test_package.sql      -- expect both checks to pass, then rollback

-- 4. APEX
-- App Builder → Export/Import → Import apex/f100.sql
-- Reuse Application ID 100 → Replace Application
```

The seed expects empty tables; re-running it without clearing the seeded rows will raise duplicate-key errors. `test_package.sql` runs inside a transaction and rolls back, so it does not change the demo data. `reset_demo.sql` only restores the two demo invoices, not the entire data set.

---

## Two-Minute Demo

1. Open the dashboard: 2 open requisitions, 2 POs awaiting receipt, 2 open invoices, 1 match exception.
2. Open **3-Way Match**. INV002 is selected first because exceptions sort to the top. ITM009 shows `QTY_EXCEEDS_RECEIPT`: 100 invoiced vs 98 received.
3. Press **Validate** → `VALIDATION_STATUS` becomes `EXCEPTION`, invoice stays `OPEN`.
4. Press **Approve** → `ORA-20002: Invoice must pass 3-way match before approval`.
5. Switch to **INV003** (all lines matched) → **Validate** (`VALIDATED` / `MATCHED`) → **Approve** (`APPROVED`) → **Pay** (`PAID`).
6. Open **Audit History** and **Approval History** to show the rows written by each action.

Reset the starting state with `plsql/reset_demo.sql`.

---

## Known Limitations

These are deliberate scope boundaries, useful to discuss in an interview:

- Matching is per invoice line, not cumulative across multiple invoices for the same PO line.
- No duplicate-invoice check (same supplier + invoice number).
- Price tolerance is a fixed 2%, not a configurable tolerance hierarchy.
- One currency per invoice; no exchange-rate handling.
- Tax is stored but not matched line by line.
- The 16 data pages are read-only grids; transaction entry is seeded, not form-driven.

Next steps: cumulative matched quantity, duplicate invoice validation, a tolerance setup table, and a REST endpoint for invoice import.

---

## Author

**Baskar Rajendiran** — entry-level Oracle APEX / SQL / PL/SQL developer, Bangalore / Chennai.

- GitHub: [github.com/baskar-inc](https://github.com/baskar-inc)
- LinkedIn: [linkedin.com/in/baskarinc](https://www.linkedin.com/in/baskarinc/)
- Email: baskar19erbt@outlook.com
