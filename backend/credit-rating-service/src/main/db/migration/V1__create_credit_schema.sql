CREATE TABLE credit_scores (
    customer_id UUID PRIMARY KEY,
    score INTEGER NOT NULL CHECK (score IN (50,150,300,500)),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE credit_score_history (
    id UUID PRIMARY KEY,
    application_id UUID NOT NULL UNIQUE,
    customer_id UUID NOT NULL REFERENCES credit_scores(customer_id),
    score INTEGER NOT NULL CHECK (score IN (50,150,300,500)),
    score_source VARCHAR(12) NOT NULL CHECK (score_source IN ('EXISTING','CALCULATED')),
    assessed_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_credit_history_customer ON credit_score_history(customer_id, assessed_at DESC);
