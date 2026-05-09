-- ════════════════════════════════════════════════════════════════════════════════════════════════════════════
-- LoanFlow: High-Fidelity PostgreSQL Simulation State (STABLE VERSION)
-- ════════════════════════════════════════════════════════════════════════════════════════════════════════════

-- Disable FK checks during seeding
SET session_replication_role = 'replica';

-- ════════════════════════════════════════════════════════════════════════════════════════════════════════════
-- PHASE 1: CREATE ENUMS (Safe Check Logic)
-- ════════════════════════════════════════════════════════════════════════════════════════════════════════════
DO $$
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_type WHERE typname = 'dtype_enum') THEN
        CREATE TYPE dtype_enum AS ENUM ('BORROWER', 'LOAN_OFFICER', 'ADMIN');
    END IF;
    IF NOT EXISTS (SELECT 1 FROM pg_type WHERE typname = 'role_enum') THEN
        CREATE TYPE role_enum AS ENUM ('BORROWER', 'LOAN_OFFICER', 'ADMIN', 'SYSTEM');
    END IF;
    IF NOT EXISTS (SELECT 1 FROM pg_type WHERE typname = 'loan_status_enum') THEN
        CREATE TYPE loan_status_enum AS ENUM ('ACTIVE', 'CLOSED', 'DEFAULTED', 'WRITTEN_OFF');
    END IF;
    IF NOT EXISTS (SELECT 1 FROM pg_type WHERE typname = 'loan_strategy_enum') THEN
        CREATE TYPE loan_strategy_enum AS ENUM ('FLAT_RATE_LOAN', 'REDUCING_BALANCE_LOAN', 'STEP_UP_EMI_LOAN');
    END IF;
    IF NOT EXISTS (SELECT 1 FROM pg_type WHERE typname = 'emi_status_enum') THEN
        CREATE TYPE emi_status_enum AS ENUM ('PENDING', 'PAID', 'OVERDUE');
    END IF;
    IF NOT EXISTS (SELECT 1 FROM pg_type WHERE typname = 'penalty_status_enum') THEN
        CREATE TYPE penalty_status_enum AS ENUM ('APPLIED', 'SETTLED', 'UNPAID', 'PENDING_PAYMENT', 'DEFAULT_WARNING');
    END IF;
    IF NOT EXISTS (SELECT 1 FROM pg_type WHERE typname = 'application_status_enum') THEN
        CREATE TYPE application_status_enum AS ENUM ('PENDING', 'UNDER_REVIEW', 'APPROVED', 'REJECTED', 'CANCELLED');
    END IF;
    IF NOT EXISTS (SELECT 1 FROM pg_type WHERE typname = 'bureau_status_enum') THEN
        CREATE TYPE bureau_status_enum AS ENUM ('AVAILABLE', 'UNAVAILABLE');
    END IF;
    IF NOT EXISTS (SELECT 1 FROM pg_type WHERE typname = 'notification_status_enum') THEN
        CREATE TYPE notification_status_enum AS ENUM ('QUEUED', 'SENT', 'FAILED');
    END IF;
    IF NOT EXISTS (SELECT 1 FROM pg_type WHERE typname = 'notification_event_type_enum') THEN
        CREATE TYPE notification_event_type_enum AS ENUM ('OVERDUE_ALERT', 'PAYMENT_REMINDER', 'LOAN_APPROVED', 'LOAN_REJECTED');
    END IF;
END $$;

DO $$
DECLARE
    -- Infrastructure IDs
    v_officer_id BIGINT;
    v_admin_id BIGINT;
    
    -- Persona IDs
    v_addr_1_id BIGINT; v_vicky_id BIGINT; v_app_1_id BIGINT; v_loan_1_id BIGINT; v_emi_1_1_id BIGINT;
    v_addr_2_id BIGINT; v_tanmay_id BIGINT; v_app_2_id BIGINT; v_loan_2_id BIGINT; v_emi_2_1_id BIGINT; v_emi_2_2_id BIGINT;
    v_addr_3_id BIGINT; v_vivek_id BIGINT; v_app_3_id BIGINT; v_loan_3_id BIGINT; v_emi_3_1_id BIGINT;

BEGIN

RAISE NOTICE 'Starting LoanFlow Seed...';

-- ════════════════════════════════════════════════════════════════════════════════════════════════════════════
-- PHASE 2: USERS
-- ════════════════════════════════════════════════════════════════════════════════════════════════════════════

INSERT INTO users (dtype, name, email, password, phone, role, is_active, is_deleted, created_at, updated_at)
VALUES ('LOAN_OFFICER', 'Rajiv Kumar', 'rajiv.kumar@loanflow.com', '$2a$10$8.UnVuG9HHgffUDAlk8qfOu5HEpA.as.r9vI08H1u5.64G9.4U9vO', '9876543210', 'LOAN_OFFICER', TRUE, FALSE, NOW(), NOW())
ON CONFLICT (email) DO UPDATE SET updated_at = EXCLUDED.updated_at RETURNING id INTO v_officer_id;

INSERT INTO loan_officer (id, employee_id, designation, loans_approved_count, loans_rejected_count)
VALUES (v_officer_id, 'LOFF-001', 'Senior Loan Officer', 25, 3) ON CONFLICT (id) DO NOTHING;

-- ════════════════════════════════════════════════════════════════════════════════════════════════════════════
-- PHASE 3-5: BORROWERS (Vicky, Tanmay, Vivek)
-- ════════════════════════════════════════════════════════════════════════════════════════════════════════════

-- Vicky
INSERT INTO addresses (flat_no, area, city, state, pincode, created_at, updated_at)
VALUES ('301', 'Bandra East', 'Mumbai', 'Maharashtra', '400051', NOW(), NOW()) RETURNING id INTO v_addr_1_id;

INSERT INTO users (dtype, name, email, password, phone, role, is_active, is_deleted, created_at, updated_at)
VALUES ('BORROWER', 'Vicky', 'vicky.ptls99@gmail.com', '$2a$10$8.UnVuG9HHgffUDAlk8qfOu5HEpA.as.r9vI08H1u5.64G9.4U9vO', '9123456789', 'BORROWER', TRUE, FALSE, NOW(), NOW())
ON CONFLICT (email) DO UPDATE SET updated_at = EXCLUDED.updated_at RETURNING id INTO v_vicky_id;

INSERT INTO borrower (id, pan_number, date_of_birth, occupation, monthly_income, address_id)
VALUES (v_vicky_id, 'ABCDE1234F', '1990-03-15', 'Software Engineer', 150000.00, v_addr_1_id) ON CONFLICT (id) DO NOTHING;

-- Tanmay
INSERT INTO addresses (flat_no, area, city, state, pincode, created_at, updated_at)
VALUES ('502', 'Koregaon Park', 'Pune', 'Maharashtra', '411001', NOW(), NOW()) RETURNING id INTO v_addr_2_id;

INSERT INTO users (dtype, name, email, password, phone, role, is_active, is_deleted, created_at, updated_at)
VALUES ('BORROWER', 'Tanmay', 'jotangiatanmay840@gmail.com', '$2a$10$8.UnVuG9HHgffUDAlk8qfOu5HEpA.as.r9vI08H1u5.64G9.4U9vO', '9234567890', 'BORROWER', TRUE, FALSE, NOW(), NOW())
ON CONFLICT (email) DO UPDATE SET updated_at = EXCLUDED.updated_at RETURNING id INTO v_tanmay_id;

INSERT INTO borrower (id, pan_number, date_of_birth, occupation, monthly_income, address_id)
VALUES (v_tanmay_id, 'FGHIJ5678K', '1988-07-22', 'Business Owner', 200000.00, v_addr_2_id) ON CONFLICT (id) DO NOTHING;

-- Vivek
INSERT INTO addresses (flat_no, area, city, state, pincode, created_at, updated_at)
VALUES ('1205', 'Indiranagar', 'Bangalore', 'Karnataka', '560038', NOW(), NOW()) RETURNING id INTO v_addr_3_id;

INSERT INTO users (dtype, name, email, password, phone, role, is_active, is_deleted, created_at, updated_at)
VALUES ('BORROWER', 'Vivek Dadhaniya', '22ce122.vivek.dadhaniya@vvpedulink.ac.in', '$2a$10$8.UnVuG9HHgffUDAlk8qfOu5HEpA.as.r9vI08H1u5.64G9.4U9vO', '9345678901', 'BORROWER', TRUE, FALSE, NOW(), NOW())
ON CONFLICT (email) DO UPDATE SET updated_at = EXCLUDED.updated_at RETURNING id INTO v_vivek_id;

INSERT INTO borrower (id, pan_number, date_of_birth, occupation, monthly_income, address_id)
VALUES (v_vivek_id, 'KLMNO9012L', '1992-11-08', 'Freelance Consultant', 120000.00, v_addr_3_id) ON CONFLICT (id) DO NOTHING;

-- ════════════════════════════════════════════════════════════════════════════════════════════════════════════
-- PHASE 6-7: APPLICATIONS & LOANS
-- ════════════════════════════════════════════════════════════════════════════════════════════════════════════

-- Vicky Loan
INSERT INTO loan_applications (application_number, borrower_id, reviewed_by, requested_amount, tenure_months, monthly_income, bureau_status, existing_monthly_emi, calculated_dti, suggested_strategy, final_strategy, status, reviewed_at, created_at, updated_at)
VALUES ('APP-VICKY-001', v_vicky_id, v_officer_id, 500000.00, 60, 150000.00, 'AVAILABLE', 0.00, 3.33, 'FLAT_RATE_LOAN', 'FLAT_RATE_LOAN', 'APPROVED', NOW() - INTERVAL '5 days', NOW() - INTERVAL '5 days', NOW())
RETURNING id INTO v_app_1_id;

INSERT INTO loans (loan_number, application_id, borrower_id, approved_by, approved_amount, interest_rate_per_annum, tenure_months, strategy, monthly_emi, outstanding_principal, over_due_count, status, disbursed_at, created_at, updated_at)
VALUES ('LN-VICKY-001', v_app_1_id, v_vicky_id, v_officer_id, 500000.00, 12.00, 60, 'FLAT_RATE_LOAN', 13333.33, 500000.00, 0, 'ACTIVE', NOW() - INTERVAL '63 days', NOW() - INTERVAL '63 days', NOW())
RETURNING id INTO v_loan_1_id;

-- Tanmay Loan
INSERT INTO loan_applications (application_number, borrower_id, reviewed_by, requested_amount, tenure_months, monthly_income, bureau_status, existing_monthly_emi, calculated_dti, suggested_strategy, final_strategy, status, reviewed_at, created_at, updated_at)
VALUES ('APP-TANMAY-002', v_tanmay_id, v_officer_id, 750000.00, 36, 200000.00, 'AVAILABLE', 15000.00, 37.50, 'REDUCING_BALANCE_LOAN', 'REDUCING_BALANCE_LOAN', 'APPROVED', NOW() - INTERVAL '5 days', NOW() - INTERVAL '5 days', NOW())
RETURNING id INTO v_app_2_id;

INSERT INTO loans (loan_number, application_id, borrower_id, approved_by, approved_amount, interest_rate_per_annum, tenure_months, strategy, monthly_emi, outstanding_principal, over_due_count, status, disbursed_at, created_at, updated_at)
VALUES ('LN-TANMAY-002', v_app_2_id, v_tanmay_id, v_officer_id, 750000.00, 14.00, 36, 'REDUCING_BALANCE_LOAN', 21687.62, 750000.00, 0, 'ACTIVE', NOW() - INTERVAL '90 days', NOW() - INTERVAL '90 days', NOW())
RETURNING id INTO v_loan_2_id;

-- Vivek Loan
INSERT INTO loan_applications (application_number, borrower_id, reviewed_by, requested_amount, tenure_months, monthly_income, bureau_status, existing_monthly_emi, calculated_dti, suggested_strategy, final_strategy, status, reviewed_at, created_at, updated_at)
VALUES ('APP-VIVEK-003', v_vivek_id, v_officer_id, 300000.00, 48, 120000.00, 'AVAILABLE', 5000.00, 25.00, 'STEP_UP_EMI_LOAN', 'STEP_UP_EMI_LOAN', 'APPROVED', NOW() - INTERVAL '5 days', NOW() - INTERVAL '5 days', NOW())
RETURNING id INTO v_app_3_id;

INSERT INTO loans (loan_number, application_id, borrower_id, approved_by, approved_amount, interest_rate_per_annum, tenure_months, strategy, monthly_emi, outstanding_principal, over_due_count, status, disbursed_at, created_at, updated_at)
VALUES ('LN-VIVEK-003', v_app_3_id, v_vivek_id, v_officer_id, 300000.00, 11.00, 48, 'STEP_UP_EMI_LOAN', 6250.00, 300000.00, 0, 'ACTIVE', NOW() - INTERVAL '31 days', NOW() - INTERVAL '31 days', NOW())
RETURNING id INTO v_loan_3_id;

-- ════════════════════════════════════════════════════════════════════════════════════════════════════════════
-- PHASE 8-10: EMI SCHEDULES, TRACKERS & NOTIFICATIONS
-- ════════════════════════════════════════════════════════════════════════════════════════════════════════════

-- Vicky Overdue (3 days)
INSERT INTO emi_schedules (loan_id, installment_number, due_date, principal_amount, interest_amount, total_emi_amount, remaining_balance, status, created_at, updated_at)
VALUES (v_loan_1_id, 1, CURRENT_DATE - INTERVAL '3 days', 8333.33, 5000.00, 13333.33, 491666.67, 'PENDING', NOW() - INTERVAL '63 days', NOW())
RETURNING id INTO v_emi_1_1_id;

INSERT INTO overdue_tracker (emi_schedule_id, loan_id, borrower_id, due_date, fixed_penalty_amount, penalty_rate, penalty_charge, penalty_status, days_overdue, alert_count, detected_at, last_alert_at, created_at, updated_at)
VALUES (v_emi_1_1_id, v_loan_1_id, v_vicky_id, CURRENT_DATE - INTERVAL '3 days', 500.00, 0.0005, 0.00, 'APPLIED', 3, 1, NOW() - INTERVAL '3 days', NOW() - INTERVAL '3 days', NOW() - INTERVAL '3 days', NOW());

INSERT INTO notifications (recipient_id, loan_id, destination, event_type, status, subject, content, retry_count, scheduled_at, created_at, updated_at)
VALUES (v_vicky_id, v_loan_1_id, 'vicky.ptls99@gmail.com', 'OVERDUE_ALERT', 'QUEUED', 'Urgent: Overdue EMI - LN-VICKY-001', '<html><body>Your payment is 3 days overdue.</body></html>', 0, NOW(), NOW(), NOW());

-- Tanmay Overdue (32 days - Critical)
INSERT INTO emi_schedules (loan_id, installment_number, due_date, principal_amount, interest_amount, total_emi_amount, remaining_balance, status, created_at, updated_at)
VALUES (v_loan_2_id, 1, CURRENT_DATE - INTERVAL '32 days', 19843.62, 1844.00, 21687.62, 730156.38, 'PENDING', NOW() - INTERVAL '90 days', NOW())
RETURNING id INTO v_emi_2_1_id;

INSERT INTO overdue_tracker (emi_schedule_id, loan_id, borrower_id, due_date, fixed_penalty_amount, penalty_rate, penalty_charge, penalty_status, days_overdue, alert_count, detected_at, last_alert_at, created_at, updated_at)
VALUES (v_emi_2_1_id, v_loan_2_id, v_tanmay_id, CURRENT_DATE - INTERVAL '32 days', 500.00, 0.0005, 21.69, 'APPLIED', 32, 1, NOW() - INTERVAL '32 days', NOW() - INTERVAL '32 days', NOW() - INTERVAL '32 days', NOW());

INSERT INTO notifications (recipient_id, loan_id, destination, event_type, status, subject, content, retry_count, scheduled_at, created_at, updated_at)
VALUES (v_tanmay_id, v_loan_2_id, 'jotangiatanmay840@gmail.com', 'OVERDUE_ALERT', 'QUEUED', 'CRITICAL Default Notice - LN-TANMAY-002', '<html><body>Your payment is 32 days overdue. Critical status.</body></html>', 0, NOW(), NOW(), NOW());

-- Vivek Overdue (1 day - Cold Start)
INSERT INTO emi_schedules (loan_id, installment_number, due_date, principal_amount, interest_amount, total_emi_amount, remaining_balance, status, created_at, updated_at)
VALUES (v_loan_3_id, 1, CURRENT_DATE - INTERVAL '1 day', 1875.00, 4375.00, 6250.00, 298125.00, 'PENDING', NOW() - INTERVAL '31 days', NOW())
RETURNING id INTO v_emi_3_1_id;

INSERT INTO overdue_tracker (emi_schedule_id, loan_id, borrower_id, due_date, fixed_penalty_amount, penalty_rate, penalty_charge, penalty_status, days_overdue, alert_count, detected_at, last_alert_at, created_at, updated_at)
VALUES (v_emi_3_1_id, v_loan_3_id, v_vivek_id, CURRENT_DATE - INTERVAL '1 day', 500.00, 0.0005, 0.00, 'APPLIED', 1, 1, NOW() - INTERVAL '1 day', NOW() - INTERVAL '1 day', NOW() - INTERVAL '1 day', NOW());

INSERT INTO notifications (recipient_id, loan_id, destination, event_type, status, subject, content, retry_count, scheduled_at, created_at, updated_at)
VALUES (v_vivek_id, v_loan_3_id, '22ce122.vivek.dadhaniya@vvpedulink.ac.in', 'OVERDUE_ALERT', 'QUEUED', 'Urgent: First Payment Missed - LN-VIVEK-003', '<html><body>Vivek, your first EMI is overdue.</body></html>', 0, NOW(), NOW(), NOW());

RAISE NOTICE 'Seed Completed Successfully.';

END $$;

-- Re-enable FK checks
SET session_replication_role = 'origin';

-- Final verification
SELECT u.name, n.destination, n.subject, n.status FROM notifications n JOIN users u ON n.recipient_id = u.id;