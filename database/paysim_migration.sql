
BEGIN;

ALTER TABLE public.transactions
    ADD COLUMN paysim_step INTEGER,
    ADD COLUMN paysim_type VARCHAR(50),
    ADD COLUMN old_balance_orig NUMERIC(18,2),
    ADD COLUMN new_balance_orig NUMERIC(18,2),
    ADD COLUMN old_balance_dest NUMERIC(18,2),
    ADD COLUMN new_balance_dest NUMERIC(18,2),
    ADD COLUMN idempotency_key TEXT,
    ADD COLUMN correlation_id TEXT,
    ADD COLUMN payment_service_status VARCHAR(50),
    ADD COLUMN ledger_service_status VARCHAR(50),
    ADD COLUMN payment_service_node VARCHAR(100),
    ADD COLUMN ledger_service_node VARCHAR(100),
    ADD COLUMN retry_count INTEGER DEFAULT 0,
    ADD COLUMN simulation_timestamp TIMESTAMPTZ;

COMMIT;
