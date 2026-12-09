-- ============================================================================
-- Reset the PIM live demo to its interview starting state
--
--   INV001  PAID    / VALIDATED  (fully paid in seed; kept for history)
--   INV002  OPEN    / EXCEPTION  (ITM009: invoiced 100 vs received 98)
--   INV003  OPEN    / PENDING    (clean happy path: validate -> approve -> pay)
--
-- Use before an interview or after a visitor has run the demo.
-- Run as WKSP_P2P in SQL Workshop / SQL Developer / SQLcl.
-- ============================================================================

BEGIN
    -- Remove anything a previous demo run created for INV003.
    DELETE FROM xxpayments
     WHERE invoice_id = 7003
       AND status = 'COMPLETED';

    DELETE FROM xxapproval_history
     WHERE transaction_type = 'INVOICE'
       AND transaction_id = 7003;

    DELETE FROM xxaudit_history
     WHERE (table_name = 'XXINVOICES' AND record_id = 7003)
        OR (table_name = 'XXPAYMENTS'
            AND change_reason LIKE '%invoice 7003%');

    -- Put INV003 back to the pre-validation state.
    UPDATE xxinvoices
       SET status            = 'OPEN',
           validation_status = 'PENDING',
           updated_by        = NULL,
           updated_date      = NULL
     WHERE invoice_id = 7003;

    -- INV001 is fully paid by seed payment 8001; keep its status consistent.
    UPDATE xxinvoices
       SET status = 'PAID'
     WHERE invoice_id = 7001;

    COMMIT;

    DBMS_OUTPUT.PUT_LINE('Demo reset: INV002 = exception, INV003 = ready to validate.');
END;
/
