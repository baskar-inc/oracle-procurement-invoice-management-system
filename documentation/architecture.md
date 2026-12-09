# Architecture

## Deployed Architecture

```text
Browser
  |
  v
Oracle APEX 26.2.1 (App 100, alias PIM)
  |-- Page 1   Dashboard (PL/SQL region)
  |-- Pages 2-17  Read-only Interactive Grids
  |-- Page 18  3-Way Match (selector + Validate / Approve / Pay)
  |
  v
PIM_INVOICE_PKG (PL/SQL)
  |-- xxv_invoice_match  (SQL view: qty + price comparison)
  |-- validate_invoice
  |-- approve_invoice
  |-- create_payment
  |-- add_audit
  |
  v
16 XX tables (Oracle Autonomous Database 23ai)
```

## Business Process

```text
Requisition
  |-- Requisition Lines
  |-- Approval History
  v
Purchase Order
  |-- PO Lines
  v
Receipts
  |-- Receipt Lines
  v
Supplier Invoices
  |-- Invoice Lines
  v
3-Way Match  <-- PO line + receipt line + invoice line
  v
Validation -> Approval -> Payment
  |
  v
Audit History
```

Master data:

```text
Departments -> Employees
Suppliers -> Supplier Sites
Items
```

## Implementation Boundary

The database, PL/SQL, and APEX layers are implemented and deployed. The APEX data pages are read-only reports; the transactional workflow is concentrated on the 3-Way Match page. Transaction entry forms and a REST import endpoint are future work.
