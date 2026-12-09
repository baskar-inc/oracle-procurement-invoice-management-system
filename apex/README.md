# APEX Application

`f100.sql` is the export of **App 100 — PIM – Procure to Pay** (alias `pim`), built on Oracle APEX 26.2.1.

## Pages

| Page | Name | Type |
|---|---|---|
| 1 | Home | Dashboard (PL/SQL region with four live counters) |
| 2 | Requisitions | Interactive Grid (read-only) |
| 3 | Purchase Orders | Interactive Grid (read-only) |
| 4 | Receipts | Interactive Grid (read-only) |
| 5 | Invoices | Interactive Grid (read-only) |
| 6 | Suppliers | Interactive Grid (read-only) |
| 7 | Items | Interactive Grid (read-only) |
| 8 | Payments | Interactive Grid (read-only) |
| 9 | Approval History | Interactive Grid (read-only) |
| 10 | Audit History | Interactive Grid (read-only) |
| 11 | Supplier Sites | Interactive Grid (read-only) |
| 12 | Requisition Lines | Interactive Grid (read-only) |
| 13 | PO Lines | Interactive Grid (read-only) |
| 14 | Receipt Lines | Interactive Grid (read-only) |
| 15 | Invoice Lines | Interactive Grid (read-only) |
| 16 | Departments | Interactive Grid (read-only) |
| 17 | Employees | Interactive Grid (read-only) |
| 18 | 3-Way Match | Interactive Grid + invoice selector + Validate / Approve / Pay |
| 9999 | Login | APEX Accounts |

## Import

1. Create or open an APEX workspace whose parsing schema owns the 16 `XX` tables (the live app uses `WKSP_P2P`).
2. **App Builder → Export/Import → Import**.
3. Upload `f100.sql`.
4. Choose **Reuse Application ID 100** (or let APEX assign a new ID).
5. **Import Application → Replace Application**.

The import includes the page processes and buttons; the PL/SQL package must already be installed (`plsql/pim_invoice_pkg.sql`).

## Authentication

The app uses **Application Express Accounts**. The public demo user is `DEMO` / `Demo#2026`; create it in **Shared Components → Application Access Control → Users** (or in workspace administration, as was done for the live demo).

The page processes map `:APP_USER` to an employee through `pim_invoice_pkg.get_employee_id`, then fall back to `MIN(employee_id)` so a non-employee demo user can still write audit rows.

## Demo State

`../plsql/reset_demo.sql` restores the interview starting point:

- INV001 — `PAID` / `VALIDATED` (history)
- INV002 — `OPEN` / `EXCEPTION` (quantity mismatch)
- INV003 — `OPEN` / `PENDING` (clean happy path)

See `APP_SPEC.md` for the as-built notes, demo script, and known limitations.
