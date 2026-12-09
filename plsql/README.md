# PL/SQL Business Logic

The deployed PL/SQL layer is in [`pim_invoice_pkg.sql`](pim_invoice_pkg.sql). It implements the rules behind the APEX **3-Way Match** page.

## Objects

| Object | Purpose |
|---|---|
| `xxv_invoice_match` | Line-level view: invoice qty vs accepted receipt qty vs ordered qty, and invoice price vs PO price (2% tolerance) |
| `xxpayment_seq` | Payment IDs above the seeded range |
| `xxapproval_hist_seq` | Approval-history IDs |
| `xxaudit_hist_seq` | Audit-history IDs |
| `PIM_INVOICE_PKG` | Validation, approval, payment, audit, and employee lookup |

## Package API

```sql
FUNCTION  get_employee_id(p_username IN VARCHAR2) RETURN NUMBER;

FUNCTION  three_way_status(p_invoice_id IN NUMBER) RETURN VARCHAR2;
-- MATCHED | EXCEPTION | NO_LINES

PROCEDURE validate_invoice(p_invoice_id IN NUMBER, p_actor_id IN NUMBER DEFAULT NULL);

PROCEDURE approve_invoice(p_invoice_id IN NUMBER,
                          p_approver_id IN NUMBER,
                          p_comments IN VARCHAR2 DEFAULT NULL);

PROCEDURE create_payment(p_invoice_id IN NUMBER,
                         p_actor_id IN NUMBER,
                         p_method IN VARCHAR2 DEFAULT 'BANK_TRANSFER');

PROCEDURE add_audit(p_table_name IN VARCHAR2,
                    p_record_id  IN NUMBER,
                    p_action     IN VARCHAR2,
                    p_old_value  IN VARCHAR2,
                    p_new_value  IN VARCHAR2,
                    p_actor_id   IN NUMBER,
                    p_reason     IN VARCHAR2 DEFAULT NULL);
```

## Rules

- **Validate** rejects invoices already `APPROVED`, `PAID`, or `CANCELLED`.
  - All lines matched → `VALIDATION_STATUS = 'MATCHED'`, `STATUS = 'VALIDATED'`.
  - Any exception → `VALIDATION_STATUS = 'EXCEPTION'`; the invoice stays `OPEN` (or returns to `HOLD` if it was `ENTERED`/`HOLD`).
- **Approve** requires `VALIDATION_STATUS = 'MATCHED'` and `STATUS = 'VALIDATED'`. It inserts an `xxapproval_history` row.
- **Pay** requires `STATUS = 'APPROVED'` and an outstanding balance (`invoice_amount - completed payments > 0`). It inserts an `xxpayments` row and sets `STATUS = 'PAID'` when fully paid.
- Every action inserts an `xxaudit_history` row.

## Run Order

```sql
@plsql/pim_invoice_pkg.sql
@plsql/test_package.sql      -- rolls back; expect 2/2 checks
@plsql/reset_demo.sql        -- optional: restore the demo invoices
```

The package uses `AUTHID CURRENT_USER`, so it runs with the privileges of the parsing schema (`WKSP_P2P` on the live demo).

## Demo Data

`reset_demo.sql` restores:

| Invoice | Status | Validation | Purpose |
|---|---|---|---|
| INV001 | PAID | VALIDATED | Paid history |
| INV002 | OPEN | EXCEPTION | ITM009: 100 invoiced vs 98 received |
| INV003 | OPEN | PENDING | Clean validate → approve → pay path |

`DEMO` is an APEX end user, not an employee row. `get_employee_id` falls back to `MIN(employee_id)` in the APEX page processes so the demo can still write audit rows.
