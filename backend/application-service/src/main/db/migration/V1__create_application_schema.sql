CREATE TABLE customers (
    id UUID PRIMARY KEY,
    full_name VARCHAR(120) NOT NULL CHECK (length(trim(full_name)) > 0),
    email VARCHAR(254) NOT NULL CHECK (length(trim(email)) > 0),
    document_type VARCHAR(20) NOT NULL CHECK (document_type IN ('PASSPORT','NATIONAL_ID','DRIVING_LICENSE')),
    identity_key CHAR(64) NOT NULL UNIQUE CHECK (identity_key ~ '^[0-9a-f]{64}$'),
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE applications (
    id UUID PRIMARY KEY,
    customer_id UUID NOT NULL REFERENCES customers(id),
    employer VARCHAR(120) NOT NULL CHECK (length(trim(employer)) > 0),
    annual_salary NUMERIC(18,2) NOT NULL CHECK (annual_salary >= 0),
    existing_credit_cards INTEGER NOT NULL CHECK (existing_credit_cards >= 0),
    status VARCHAR(40) NOT NULL DEFAULT 'SUBMITTED',
    credit_score INTEGER,
    card_type VARCHAR(10),
    credit_limit NUMERIC(18,2),
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT application_decision_check CHECK ((
        CASE status
          WHEN 'SUBMITTED' THEN credit_score IS NULL AND card_type IS NULL AND credit_limit IS NULL
          WHEN 'CREDIT_CHECK_PENDING' THEN credit_score IS NULL AND card_type IS NULL AND credit_limit IS NULL
          WHEN 'APPROVED' THEN (credit_score = 500 AND card_type = 'PLATINUM' AND credit_limit = 40000)
                           OR (credit_score = 300 AND card_type = 'GOLD' AND credit_limit = 20000)
                           OR (credit_score = 150 AND card_type = 'VISA' AND credit_limit = 10000)
          WHEN 'ADDITIONAL_DOCUMENTS_REQUIRED' THEN credit_score = 50 AND card_type IS NULL AND credit_limit IS NULL
          ELSE FALSE
        END
    ) IS TRUE)
);

CREATE INDEX idx_applications_customer_created ON applications(customer_id, created_at DESC);
CREATE INDEX idx_applications_status ON applications(status);
