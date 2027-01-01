-- Run against credit_db. All fixture writes are rolled back.
BEGIN;
DO $$
DECLARE c UUID := gen_random_uuid(); a UUID := gen_random_uuid();
BEGIN
    INSERT INTO credit_scores(customer_id,score) VALUES(c,300);
    INSERT INTO credit_score_history(id,application_id,customer_id,score,score_source)
    VALUES(gen_random_uuid(),a,c,300,'CALCULATED');
    IF (SELECT score FROM credit_scores WHERE customer_id=c) IS DISTINCT FROM 300 THEN
        RAISE EXCEPTION 'Existing score lookup failed';
    END IF;
    BEGIN
        UPDATE credit_scores SET score=700 WHERE customer_id=c;
        RAISE EXCEPTION 'Invalid score accepted';
    EXCEPTION WHEN check_violation THEN NULL;
    END;
    BEGIN
        INSERT INTO credit_score_history(id,application_id,customer_id,score,score_source)
        VALUES(gen_random_uuid(),a,c,300,'EXISTING');
        RAISE EXCEPTION 'Duplicate assessment accepted';
    EXCEPTION WHEN unique_violation THEN NULL;
    END;
    BEGIN
        INSERT INTO credit_score_history(id,application_id,customer_id,score,score_source)
        VALUES(gen_random_uuid(),gen_random_uuid(),c,300,'UNKNOWN');
        RAISE EXCEPTION 'Unknown source accepted';
    EXCEPTION WHEN check_violation THEN NULL;
    END;
    RAISE NOTICE 'PASS stored score, score constraint, idempotency and source constraint';
END $$;
ROLLBACK;
SELECT version, description, success FROM flyway_schema_history ORDER BY installed_rank;
