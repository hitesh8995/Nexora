-- Run against application_db. All fixture writes are rolled back.
BEGIN;
DO $$
DECLARE c UUID := gen_random_uuid(); a UUID := gen_random_uuid();
BEGIN
    INSERT INTO customers(id,full_name,email,document_type,identity_key)
    VALUES(c,'Alex Demo','alex@example.test','PASSPORT',replace(c::text,'-','') || replace(c::text,'-',''));
    INSERT INTO applications(id,customer_id,employer,annual_salary,existing_credit_cards)
    VALUES(a,c,'Demo Company',250000,1);
    UPDATE applications SET status='APPROVED',credit_score=500,card_type='PLATINUM',credit_limit=40000 WHERE id=a;
    IF NOT EXISTS (SELECT 1 FROM applications WHERE id=a AND status='APPROVED' AND credit_limit=40000) THEN
        RAISE EXCEPTION 'Approval persistence failed';
    END IF;
    BEGIN
        UPDATE applications SET credit_limit=1 WHERE id=a;
        RAISE EXCEPTION 'Incorrect limit accepted';
    EXCEPTION WHEN check_violation THEN NULL;
    END;
    BEGIN
        UPDATE applications SET credit_score=NULL WHERE id=a;
        RAISE EXCEPTION 'NULL score accepted';
    EXCEPTION WHEN check_violation THEN NULL;
    END;
    BEGIN
        UPDATE applications SET annual_salary=-1 WHERE id=a;
        RAISE EXCEPTION 'Negative salary accepted';
    EXCEPTION WHEN check_violation THEN NULL;
    END;
    BEGIN
        INSERT INTO applications(id,customer_id,employer,annual_salary,existing_credit_cards)
        VALUES(gen_random_uuid(),gen_random_uuid(),'Demo Company',100000,0);
        RAISE EXCEPTION 'Orphan application accepted';
    EXCEPTION WHEN foreign_key_violation THEN NULL;
    END;
    RAISE NOTICE 'PASS application persistence, decision constraints, salary and foreign key';
END $$;
ROLLBACK;
SELECT version, description, success FROM flyway_schema_history ORDER BY installed_rank;
