# PIM — APEX Application Specification

**Goal:** turn the 16-table schema into a working Procure-to-Pay app that you can demo in interviews and link from your resume.

**Demo story:** create a requisition → approve it → raise a PO → receive goods → enter a supplier invoice → run 3-way match → approve → pay → show the audit trail.

---

## 0. As built (9 December 2026)

**Live app:** https://GF5DF113B87E7C3-P2PDB.adb.ap-hyderabad-1.oraclecloudapps.com/ords/r/p2p/pim/login
**Demo login:** `DEMO` / `Demo#2026`

| Item | Deployed |
|---|---|
| Platform | OCI Autonomous Database (Always Free), APEX 26.2.1 |
| Application | App 100, alias `pim`, 18 pages including login |
| Authentication | APEX Accounts (login page 9999) |
| Database | 16 tables, 27 foreign keys, seeded P2P flow |
| PL/SQL | `PIM_INVOICE_PKG`, `xxv_invoice_match`, 3 sequences |
| Dashboard | Page 1 — four live counters (requisitions, receipts, open invoices, exceptions) |
| 3-Way Match | Page 18 — invoice selector + Validate / Approve / Pay buttons |
| Data pages | Pages 2–17 — read-only Interactive Grids over the 16 tables |

The 16 table pages were generated with **Create App → From Existing Tables** and left read-only. The custom work is the dashboard (page 1) and the transactional 3-way match page (page 18). Sections 2–4 below are the original, fuller build plan; they are useful for describing what a production version would add, but they are not a claim that every form page exists.

**Seeded demo state**

| Invoice | Status | Validation | Purpose |
|---|---|---|---|
| INV001 | PAID | VALIDATED | Paid-history example, excluded from the selector |
| INV002 | OPEN | EXCEPTION | Quantity exception: ITM009 invoiced 100 vs received 98 |
| INV003 | OPEN | PENDING | Clean happy path: Validate → Approve → Pay |

Run `plsql/reset_demo.sql` before an interview or after a visitor has changed the data.

**Importing the app:** `apex/f100.sql` is the APEX export. In App Builder → Export/Import → Import, upload it, choose **Reuse Application ID 100**, then **Replace Application**. The parsing schema must be `WKSP_P2P`.

---

## 1. Database objects to add

Run `sql/pim_invoice_pkg.sql` first. It adds:

- `xxv_invoice_match` — line-level comparison of invoice qty, received qty, ordered qty, and price variance
- `xxpayment_seq`, `xxapproval_hist_seq`, `xxaudit_hist_seq`
- `PIM_INVOICE_PKG` — 3-way match, validation, approval, payment, audit

Run `sql/test_package.sql` to confirm it works.

**If the test says `QTY_EXCEEDS_RECEIPT`:** your sample receipts have fewer accepted quantities than invoiced. That is correct behaviour, not a bug. Either record more receipts or enter an invoice with a smaller quantity.

**If the test says `PRICE_VARIANCE`:** invoice unit price differs from PO price by more than 2%. Adjust the data or change the tolerance in the view (line: `pol.unit_price * 0.02`).

---

## 2. App setup

| Setting | Value |
|---|---|
| Name | PIM – Procure to Pay |
| Alias | `pim` |
| Theme | Universal Theme (Redwood look) |
| Authentication | Application Express Accounts |
| Demo user | `DEMO` / `Demo#2026` (email `demo@example.com`) |
| App URL | `https://GF5DF113B87E7C3-P2PDB.adb.ap-hyderabad-1.oraclecloudapps.com/ords/r/p2p/pim/login` |

Create the `DEMO` user in **App Builder → App → Shared Components → Application Access Control → Users**.

Map the APEX user to an employee with `pim_invoice_pkg.get_employee_id(:APP_USER)`. If it returns null (demo user email is not in `xxemployees`), fall back to `MIN(employee_id)`.

---

## 3. Pages

Build in this order. Do not gold-plate page 1 before the flow works.

| # | Page | Type | Key content |
|---|---|---|---|
| 1 | Dashboard | Cards + charts | Open requisitions, POs awaiting receipt, invoices to match, payments due |
| 2 | Suppliers | Interactive Grid + form | Supplier and supplier sites (master-detail) |
| 3 | Items | Interactive Grid + form | Item master |
| 4 | Requisitions | IG + form + lines | Create requisition, add lines, submit |
| 5 | Approvals | IG | Pending requisitions and invoices; Approve / Reject |
| 6 | Purchase Orders | IG + form + lines | Create PO from approved requisition |
| 7 | Receipts | Form + lines | Receive against PO lines; accepted / rejected qty |
| 8 | Invoices | IG + form + lines | Enter invoice, match to PO line |
| 9 | **3-Way Match** | IG + buttons | `xxv_invoice_match` for one invoice; Validate / Approve |
| 10 | Payments | IG + button | Approved invoices with outstanding balance; Pay |
| 11 | History | IG | `xxapproval_history` + `xxaudit_history` |

### Dashboard card query

```sql
SELECT 'Open Requisitions' AS label, COUNT(*) AS value
  FROM xxrequisitions
 WHERE approval_status = 'PENDING'
UNION ALL
SELECT 'POs Awaiting Receipt', COUNT(*)
  FROM xxpurchase_order po
 WHERE po.status IN ('APPROVED', 'OPEN')
   AND EXISTS (
       SELECT 1
         FROM xxpo_lines pol
        WHERE pol.purchase_order_id = po.purchase_order_id
          AND pol.quantity > NVL((
              SELECT SUM(rl.accepted_quantity)
                FROM xxreceipt_lines rl
                JOIN xxreceipts r ON r.receipt_id = rl.receipt_id
               WHERE rl.po_line_id = pol.po_line_id
                 AND r.status <> 'CANCELLED'
          ), 0)
   )
UNION ALL
SELECT 'Invoices to Match', COUNT(*)
  FROM xxinvoices
 WHERE status IN ('ENTERED', 'HOLD')
UNION ALL
SELECT 'Payments Due (7 days)', COUNT(*)
  FROM xxinvoices
 WHERE status = 'APPROVED'
   AND due_date <= SYSDATE + 7;
```

### Requisition submit (page 4 process)

```sql
DECLARE
    v_emp_id NUMBER := pim_invoice_pkg.get_employee_id(:APP_USER);
BEGIN
    IF v_emp_id IS NULL THEN
        SELECT MIN(employee_id) INTO v_emp_id FROM xxemployees;
    END IF;

    UPDATE xxrequisitions
       SET status          = 'SUBMITTED',
           approval_status = 'PENDING',
           updated_by      = v_emp_id,
           updated_date    = SYSDATE
     WHERE requisition_id = :P4_REQUISITION_ID;

    INSERT INTO xxapproval_history (
        approval_history_id, transaction_type, transaction_id,
        approval_level, approver_id, approval_status,
        approval_date, comments, created_by
    ) VALUES (
        xxapproval_hist_seq.NEXTVAL, 'REQUISITION', :P4_REQUISITION_ID,
        1, v_emp_id, 'SUBMITTED',
        SYSDATE, 'Submitted for approval', v_emp_id
    );
END;
```

### 3-Way Match page (page 9)

- Page item `P9_INVOICE_ID` — LOV: `SELECT invoice_number || ' (' || invoice_amount || ')' AS display, invoice_id AS return FROM xxinvoices WHERE status IN ('ENTERED','HOLD','VALIDATED','APPROVED') ORDER BY invoice_id DESC`
- Interactive Grid source:

```sql
SELECT *
  FROM xxv_invoice_match
 WHERE invoice_id = :P9_INVOICE_ID
```

- Summary region (HTML or cards):

```sql
SELECT invoice_number,
       supplier_name,
       invoice_amount,
       validation_status,
       COUNT(*) AS line_count,
       SUM(CASE WHEN line_match_status <> 'MATCHED' THEN 1 ELSE 0 END) AS exception_lines
  FROM xxv_invoice_match
 WHERE invoice_id = :P9_INVOICE_ID
 GROUP BY invoice_number, supplier_name, invoice_amount, validation_status;
```

- **Validate Invoice** button → process:

```sql
DECLARE
    v_emp_id NUMBER := pim_invoice_pkg.get_employee_id(:APP_USER);
BEGIN
    IF v_emp_id IS NULL THEN
        SELECT MIN(employee_id) INTO v_emp_id FROM xxemployees;
    END IF;

    pim_invoice_pkg.validate_invoice(:P9_INVOICE_ID, v_emp_id);
END;
```

After success: refresh the IG and the summary, show a success message with `:P9_INVOICE_ID`.

- **Approve Invoice** button → process:

```sql
DECLARE
    v_emp_id NUMBER := pim_invoice_pkg.get_employee_id(:APP_USER);
BEGIN
    IF v_emp_id IS NULL THEN
        SELECT MIN(employee_id) INTO v_emp_id FROM xxemployees;
    END IF;

    pim_invoice_pkg.approve_invoice(:P9_INVOICE_ID, v_emp_id, :P9_COMMENTS);
END;
```

### Payments page (page 10)

- IG source: approved invoices with outstanding balance:

```sql
SELECT i.invoice_id,
       i.invoice_number,
       s.supplier_name,
       i.invoice_amount,
       NVL(SUM(CASE WHEN p.status = 'COMPLETED' THEN p.payment_amount ELSE 0 END), 0) AS paid_amount,
       i.invoice_amount
         - NVL(SUM(CASE WHEN p.status = 'COMPLETED' THEN p.payment_amount ELSE 0 END), 0) AS outstanding,
       i.currency_code,
       i.due_date
  FROM xxinvoices i
  JOIN xxsuppliers s ON s.supplier_id = i.supplier_id
  LEFT JOIN xxpayments p ON p.invoice_id = i.invoice_id
 WHERE i.status = 'APPROVED'
 GROUP BY i.invoice_id, i.invoice_number, s.supplier_name,
          i.invoice_amount, i.currency_code, i.due_date
HAVING i.invoice_amount
       - NVL(SUM(CASE WHEN p.status = 'COMPLETED' THEN p.payment_amount ELSE 0 END), 0) > 0;
```

- **Pay** button → `pim_invoice_pkg.create_payment(:P10_INVOICE_ID, v_emp_id, :P10_METHOD);`

---

## 4. Build order (10 working days)

| Day | Work |
|---|---|
| 1 | Run DB scripts, fix data, create app shell + auth + demo user |
| 2 | Suppliers, Items |
| 3 | Requisitions + lines |
| 4 | Approvals + PO |
| 5 | Receipts |
| 6 | Invoices + lines |
| 7 | 3-Way Match page |
| 8 | Payments + History |
| 9 | Dashboard, LOVs, navigation, messages |
| 10 | Test end-to-end, screenshots, video, deploy |

**Shortcut:** create the first draft with **App Builder → Create Application → From Existing Tables**, select the `XX%` tables, and let APEX scaffold the forms and reports. Then customise. It saves 2–3 days.

---

## 5. Deployment and sharing

**Status: deployed 9 December 2026.**

1. App → **Shared Components → Friendly URL** → set to `pim`.
2. App → **Application Properties → Security** → authentication = Application Express Accounts.
3. Test in an **incognito window** with `DEMO / Demo#2026`.
4. Record a 3-minute demo: dashboard → INV002 exception → approval blocked → switch to INV003 → validate → approve → pay → audit history.
5. Put in GitHub README:
   - App URL
   - Demo login
   - Screenshots
   - Video link (optional, once recorded)
6. Never share an App Builder session URL. Share only the app URL.

---

## 6. Known simplifications (be ready to say these)

Interviewers respect honesty about scope. Say:

- The match is per invoice line, not cumulative across multiple invoices for the same PO line.
- There is no duplicate-invoice check (same supplier + invoice number).
- Price tolerance is a fixed 2%; real AP setups use tolerance hierarchies.
- One currency per invoice; no exchange-rate handling.
- Tax is stored but not matched line by line.

Then say what you would add next: cumulative matched quantity, duplicate invoice validation, tolerance setup table, and a REST endpoint for invoice import.

---

## 7. Two-minute interview script

> "This is a Procure-to-Pay app I built on Oracle APEX. The schema has 16 tables covering requisitions, POs, receipts, invoices, payments, approvals, and audit.
>
> A requisition is created and submitted for approval. Once approved, it becomes a purchase order. When goods arrive, a receipt records accepted and rejected quantities.
>
> The invoice page links each invoice line to a PO line. The 3-way match view compares invoiced quantity against accepted receipts, and invoice price against PO price with a 2% tolerance. If quantity exceeds receipts, the line is flagged `QTY_EXCEEDS_RECEIPT`; if price varies more than 2%, it is flagged `PRICE_VARIANCE`.
>
> The Validate button calls a PL/SQL package that sets the invoice to VALIDATED only when every line matches. Otherwise it sets VALIDATION_STATUS to EXCEPTION, leaves the invoice OPEN, and approval is blocked. Payment is blocked until approval. Every action writes to the audit table.
>
> The business rules are enforced in the database, not just the UI, so the same logic would work from a REST API or a batch job."

Then be ready for: "What if one PO has 100 lines?", "How would you scale this?", "Why 2% tolerance?", "What happens on partial receipt?"
