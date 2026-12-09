-- ============================================================================
-- Safe test for pim_invoice_pkg
-- Everything is rolled back at the end. Sequences still advance, which is fine.
-- Run in SQL Workshop / SQL Developer (enable DBMS Output panel to see messages).
-- ============================================================================

DECLARE
    v_invoice_id NUMBER;
    v_emp_id     NUMBER;
    v_status     VARCHAR2(30);
BEGIN
    SELECT MIN(i.invoice_id)
      INTO v_invoice_id
      FROM xxinvoices i
     WHERE i.invoice_amount > NVL((SELECT SUM(p.payment_amount)
                                     FROM xxpayments p
                                    WHERE p.invoice_id = i.invoice_id
                                      AND p.status = 'COMPLETED'), 0)
       AND NOT EXISTS (SELECT 1
                         FROM xxv_invoice_match m
                        WHERE m.invoice_id = i.invoice_id
                          AND m.line_match_status <> 'MATCHED');

    SELECT MIN(employee_id) INTO v_emp_id FROM xxemployees;

    IF v_invoice_id IS NULL OR v_emp_id IS NULL THEN
        DBMS_OUTPUT.PUT_LINE('No invoice or employee rows found. Load sample data first.');
    ELSE
        DBMS_OUTPUT.PUT_LINE('Invoice: ' || v_invoice_id || ' / Employee: ' || v_emp_id);

        v_status := pim_invoice_pkg.three_way_status(v_invoice_id);
        DBMS_OUTPUT.PUT_LINE('3-way status: ' || v_status);

        pim_invoice_pkg.validate_invoice(v_invoice_id, v_emp_id);
        DBMS_OUTPUT.PUT_LINE('validate_invoice completed.');

        IF v_status = 'MATCHED' THEN
            pim_invoice_pkg.approve_invoice(v_invoice_id, v_emp_id, 'Test approval');
            DBMS_OUTPUT.PUT_LINE('approve_invoice completed.');

            pim_invoice_pkg.create_payment(v_invoice_id, v_emp_id, 'BANK_TRANSFER');
            DBMS_OUTPUT.PUT_LINE('create_payment completed.');
        END IF;

        DBMS_OUTPUT.PUT_LINE('Rolling back test changes.');
        ROLLBACK;
    END IF;
END;
/

-- Inspect the line-level match result for the same invoice
SELECT invoice_id,
       invoice_number,
       invoice_line_id,
       po_line_id,
       invoiced_qty,
       received_qty,
       ordered_qty,
       invoice_price,
       po_price,
       price_variance_pct,
       line_match_status
  FROM xxv_invoice_match
 ORDER BY invoice_id, invoice_line_id;
