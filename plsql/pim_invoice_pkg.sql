-- ============================================================================
-- Oracle Procurement & Invoice Management System (PIM)
-- PL/SQL layer: 3-way match, invoice validation, approval, payment, audit
-- Target: Oracle Database 19c+ / 23ai Free
-- Run order: view -> sequences -> package spec -> package body
-- ============================================================================

-- ----------------------------------------------------------------------------
-- 1. Line-level 3-way match view
--    Compares: invoiced qty vs received qty vs ordered qty, and invoice price
--    vs PO price. Price tolerance is 2%.
-- ----------------------------------------------------------------------------
CREATE OR REPLACE VIEW xxv_invoice_match AS
SELECT
    i.invoice_id,
    i.invoice_number,
    i.invoice_date,
    i.due_date,
    i.status              AS invoice_status,
    i.validation_status,
    i.invoice_amount,
    s.supplier_id,
    s.supplier_name,
    il.invoice_line_id,
    il.po_line_id,
    il.item_id,
    it.item_code,
    it.item_name,
    il.quantity           AS invoiced_qty,
    il.unit_price         AS invoice_price,
    pol.quantity          AS ordered_qty,
    pol.unit_price        AS po_price,
    NVL(recv.received_qty, 0) AS received_qty,
    ROUND(
        CASE
            WHEN NVL(pol.unit_price, 0) = 0 THEN 0
            ELSE ABS(NVL(il.unit_price, 0) - pol.unit_price) / pol.unit_price * 100
        END, 2) AS price_variance_pct,
    CASE
        WHEN pol.po_line_id IS NULL THEN 'NO_PO_LINE'
        WHEN NVL(il.quantity, 0) > NVL(recv.received_qty, 0) + 0.0005 THEN 'QTY_EXCEEDS_RECEIPT'
        WHEN NVL(pol.unit_price, 0) > 0
             AND ABS(NVL(il.unit_price, 0) - pol.unit_price) > pol.unit_price * 0.02 THEN 'PRICE_VARIANCE'
        ELSE 'MATCHED'
    END AS line_match_status
FROM xxinvoices i
JOIN xxsuppliers s
  ON s.supplier_id = i.supplier_id
JOIN xxinvoice_lines il
  ON il.invoice_id = i.invoice_id
LEFT JOIN xxpo_lines pol
  ON pol.po_line_id = il.po_line_id
LEFT JOIN xxitems it
  ON it.item_id = il.item_id
LEFT JOIN (
    SELECT rl.po_line_id, SUM(rl.accepted_quantity) AS received_qty
    FROM xxreceipt_lines rl
    JOIN xxreceipts r
      ON r.receipt_id = rl.receipt_id
    WHERE r.status <> 'CANCELLED'
    GROUP BY rl.po_line_id
) recv
  ON recv.po_line_id = il.po_line_id;

-- ----------------------------------------------------------------------------
-- 2. Sequences for tables the package inserts into
--    Skip any CREATE that fails with ORA-00955 (name already used).
--    The seed data uses IDs 8001+ for payments and 9001+ for history,
--    so the sequences start at 10000 to stay above every seeded row.
-- ----------------------------------------------------------------------------
CREATE SEQUENCE xxpayment_seq       START WITH 10000 NOCACHE;
CREATE SEQUENCE xxapproval_hist_seq START WITH 10000 NOCACHE;
CREATE SEQUENCE xxaudit_hist_seq    START WITH 10100 NOCACHE;

-- ----------------------------------------------------------------------------
-- 3. Package specification
-- ----------------------------------------------------------------------------
CREATE OR REPLACE PACKAGE pim_invoice_pkg AUTHID CURRENT_USER AS

    -- Resolve an APEX/DB username to an employee id using xxemployees.email.
    FUNCTION get_employee_id(p_username IN VARCHAR2) RETURN NUMBER;

    -- 'MATCHED' | 'EXCEPTION' | 'NO_LINES'
    FUNCTION three_way_status(p_invoice_id IN NUMBER) RETURN VARCHAR2;

    -- Runs 3-way match, sets validation_status and status, writes audit row.
    PROCEDURE validate_invoice(
        p_invoice_id IN NUMBER,
        p_actor_id   IN NUMBER DEFAULT NULL
    );

    -- Only a MATCHED + VALIDATED invoice can be approved.
    PROCEDURE approve_invoice(
        p_invoice_id IN NUMBER,
        p_approver_id IN NUMBER,
        p_comments   IN VARCHAR2 DEFAULT NULL
    );

    -- Pays the outstanding balance of an APPROVED invoice.
    PROCEDURE create_payment(
        p_invoice_id IN NUMBER,
        p_actor_id   IN NUMBER,
        p_method     IN VARCHAR2 DEFAULT 'BANK_TRANSFER'
    );

    -- Generic audit writer.
    PROCEDURE add_audit(
        p_table_name IN VARCHAR2,
        p_record_id  IN NUMBER,
        p_action     IN VARCHAR2,
        p_old_value  IN VARCHAR2,
        p_new_value  IN VARCHAR2,
        p_actor_id   IN NUMBER,
        p_reason     IN VARCHAR2 DEFAULT NULL
    );

END pim_invoice_pkg;
/

-- ----------------------------------------------------------------------------
-- 4. Package body
-- ----------------------------------------------------------------------------
CREATE OR REPLACE PACKAGE BODY pim_invoice_pkg AS

    FUNCTION get_employee_id(p_username IN VARCHAR2) RETURN NUMBER IS
        v_employee_id NUMBER;
    BEGIN
        SELECT MIN(employee_id)
          INTO v_employee_id
          FROM xxemployees
         WHERE LOWER(email) = LOWER(p_username);
        RETURN v_employee_id;
    END get_employee_id;

    FUNCTION three_way_status(p_invoice_id IN NUMBER) RETURN VARCHAR2 IS
        v_lines NUMBER := 0;
        v_bad   NUMBER := 0;
    BEGIN
        SELECT COUNT(*),
               NVL(SUM(CASE WHEN line_match_status <> 'MATCHED' THEN 1 ELSE 0 END), 0)
          INTO v_lines, v_bad
          FROM xxv_invoice_match
         WHERE invoice_id = p_invoice_id;

        IF v_lines = 0 THEN
            RETURN 'NO_LINES';
        ELSIF v_bad > 0 THEN
            RETURN 'EXCEPTION';
        ELSE
            RETURN 'MATCHED';
        END IF;
    END three_way_status;

    PROCEDURE add_audit(
        p_table_name IN VARCHAR2,
        p_record_id  IN NUMBER,
        p_action     IN VARCHAR2,
        p_old_value  IN VARCHAR2,
        p_new_value  IN VARCHAR2,
        p_actor_id   IN NUMBER,
        p_reason     IN VARCHAR2
    ) IS
    BEGIN
        INSERT INTO xxaudit_history (
            audit_history_id, table_name, record_id, action_type,
            old_value, new_value, changed_by, changed_date, change_reason
        ) VALUES (
            xxaudit_hist_seq.NEXTVAL, p_table_name, p_record_id, p_action,
            p_old_value, p_new_value, p_actor_id, SYSDATE, p_reason
        );
    END add_audit;

    PROCEDURE validate_invoice(
        p_invoice_id IN NUMBER,
        p_actor_id   IN NUMBER
    ) IS
        v_status VARCHAR2(20);
        v_match  VARCHAR2(30);
    BEGIN
        IF p_actor_id IS NULL THEN
            RAISE_APPLICATION_ERROR(-20000, 'A valid employee id is required');
        END IF;

        SELECT status
          INTO v_status
          FROM xxinvoices
         WHERE invoice_id = p_invoice_id
           FOR UPDATE;

        IF v_status IN ('APPROVED', 'PAID', 'CANCELLED') THEN
            RAISE_APPLICATION_ERROR(-20006,
                'Invoice ' || p_invoice_id || ' is already ' || v_status);
        END IF;

        v_match := three_way_status(p_invoice_id);

        UPDATE xxinvoices
           SET validation_status = CASE WHEN v_match = 'MATCHED' THEN 'MATCHED' ELSE 'EXCEPTION' END,
               status            = CASE WHEN v_match = 'MATCHED' THEN 'VALIDATED'
                                        WHEN v_status IN ('ENTERED', 'HOLD') THEN 'HOLD'
                                        ELSE v_status END,
               updated_by        = p_actor_id,
               updated_date      = SYSDATE
         WHERE invoice_id = p_invoice_id;

        add_audit('XXINVOICES', p_invoice_id, 'VALIDATE',
                  v_status, v_match, p_actor_id,
                  '3-way match result: ' || v_match);
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE_APPLICATION_ERROR(-20001, 'Invoice ' || p_invoice_id || ' not found');
    END validate_invoice;

    PROCEDURE approve_invoice(
        p_invoice_id  IN NUMBER,
        p_approver_id IN NUMBER,
        p_comments    IN VARCHAR2
    ) IS
        v_status     VARCHAR2(20);
        v_validation VARCHAR2(20);
    BEGIN
        IF p_approver_id IS NULL THEN
            RAISE_APPLICATION_ERROR(-20000, 'A valid approver id is required');
        END IF;

        SELECT status, validation_status
          INTO v_status, v_validation
          FROM xxinvoices
         WHERE invoice_id = p_invoice_id
           FOR UPDATE;

        IF v_validation <> 'MATCHED' THEN
            RAISE_APPLICATION_ERROR(-20002,
                'Invoice must pass 3-way match before approval');
        END IF;

        IF v_status <> 'VALIDATED' THEN
            RAISE_APPLICATION_ERROR(-20003,
                'Only a validated invoice can be approved (current: ' || v_status || ')');
        END IF;

        UPDATE xxinvoices
           SET status       = 'APPROVED',
               updated_by   = p_approver_id,
               updated_date = SYSDATE
         WHERE invoice_id = p_invoice_id;

        INSERT INTO xxapproval_history (
            approval_history_id, transaction_type, transaction_id,
            approval_level, approver_id, approval_status,
            approval_date, comments, created_by
        ) VALUES (
            xxapproval_hist_seq.NEXTVAL, 'INVOICE', p_invoice_id,
            1, p_approver_id, 'APPROVED',
            SYSDATE, p_comments, p_approver_id
        );

        add_audit('XXINVOICES', p_invoice_id, 'APPROVE',
                  v_status, 'APPROVED', p_approver_id, p_comments);
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE_APPLICATION_ERROR(-20001, 'Invoice ' || p_invoice_id || ' not found');
    END approve_invoice;

    PROCEDURE create_payment(
        p_invoice_id IN NUMBER,
        p_actor_id   IN NUMBER,
        p_method     IN VARCHAR2
    ) IS
        v_status     VARCHAR2(20);
        v_total      NUMBER;
        v_paid       NUMBER;
        v_due        NUMBER;
        v_payment_id NUMBER;
    BEGIN
        IF p_actor_id IS NULL THEN
            RAISE_APPLICATION_ERROR(-20000, 'A valid employee id is required');
        END IF;

        SELECT status, invoice_amount
          INTO v_status, v_total
          FROM xxinvoices
         WHERE invoice_id = p_invoice_id
           FOR UPDATE;

        IF v_status <> 'APPROVED' THEN
            RAISE_APPLICATION_ERROR(-20004,
                'Invoice must be approved before payment (current: ' || v_status || ')');
        END IF;

        SELECT NVL(SUM(payment_amount), 0)
          INTO v_paid
          FROM xxpayments
         WHERE invoice_id = p_invoice_id
           AND status = 'COMPLETED';

        v_due := v_total - v_paid;

        IF v_due <= 0 THEN
            RAISE_APPLICATION_ERROR(-20005, 'Invoice is already fully paid');
        END IF;

        v_payment_id := xxpayment_seq.NEXTVAL;

        INSERT INTO xxpayments (
            payment_id, payment_number, invoice_id, supplier_id,
            payment_date, payment_amount, payment_method,
            currency_code, status, created_by
        )
        SELECT v_payment_id,
               'PAY-' || TO_CHAR(v_payment_id),
               i.invoice_id,
               i.supplier_id,
               SYSDATE,
               v_due,
               p_method,
               i.currency_code,
               'COMPLETED',
               p_actor_id
          FROM xxinvoices i
         WHERE i.invoice_id = p_invoice_id;

        IF v_due >= v_total - 0.01 THEN
            UPDATE xxinvoices
               SET status       = 'PAID',
                   updated_by   = p_actor_id,
                   updated_date = SYSDATE
             WHERE invoice_id = p_invoice_id;
        END IF;

        add_audit('XXPAYMENTS', v_payment_id, 'CREATE',
                  NULL, 'Amount ' || v_due, p_actor_id,
                  'Payment for invoice ' || p_invoice_id);
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE_APPLICATION_ERROR(-20001, 'Invoice ' || p_invoice_id || ' not found');
    END create_payment;

END pim_invoice_pkg;
/

COMMIT;
