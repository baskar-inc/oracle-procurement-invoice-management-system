# Database Design

## Scope

The database models the core entities required for an Oracle Procurement & Invoice Management System: master data, procurement transactions, receiving, accounts payable, and control history.

## Core Tables

- `xxdepartments` — organizational departments.
- `xxemployees` — employees and their department assignments.
- `xxsuppliers` — supplier master data.
- `xxsupplier_sites` — supplier site and contact data.
- `xxitems` — item master data.
- `xxrequisitions` — purchase requisition headers.
- `xxrequisition_lines` — requisition line details.
- `xxpurchase_order` — purchase order headers.
- `xxpo_lines` — purchase order line details.
- `xxreceipts` — receipt headers.
- `xxreceipt_lines` — receipt line details.
- `xxinvoices` — supplier invoice headers.
- `xxinvoice_lines` — supplier invoice line details.
- `xxpayments` — supplier payment records.
- `xxapproval_history` — transaction approval history.
- `xxaudit_history` — audit/change history.

## Major Relationships

The foreign-key script establishes 27 relationships, including:

- Supplier → Supplier Sites
- Employee → Requisitions / Approvals / Buyers / Receivers
- Requisition → Requisition Lines
- Item → Requisition Lines / PO Lines / Invoice Lines
- Supplier → Purchase Orders / Receipts / Invoices / Payments
- Supplier Site → Purchase Orders / Invoices
- Purchase Order → PO Lines / Receipts
- PO Line → Receipt Lines / Invoice Lines
- Invoice → Invoice Lines / Payments

## Supporting Objects

| Object | Type | Purpose |
|---|---|---|
| `xxv_invoice_match` | View | Line-level 3-way match: invoice qty vs accepted receipt qty vs ordered qty, and price variance |
| `xxpayment_seq` | Sequence | Payment IDs above the seeded range |
| `xxapproval_hist_seq` | Sequence | Approval-history IDs |
| `xxaudit_hist_seq` | Sequence | Audit-history IDs |
| `PIM_INVOICE_PKG` | Package | Validation, approval, payment, audit, employee lookup |

## Design Notes

- Header and line tables use surrogate primary keys and explicit foreign keys.
- Status and validation columns use constrained `VARCHAR2` values instead of lookup tables, to keep the portfolio schema readable.
- The 3-way match is implemented as a view so the rule is visible in SQL and reusable by any caller.
- The package uses `AUTHID CURRENT_USER` and raises `RAISE_APPLICATION_ERROR` for business-rule violations.
