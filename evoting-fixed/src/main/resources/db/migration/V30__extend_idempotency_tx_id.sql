-- V30__extend_idempotency_tx_id.sql
-- Widens idempotency_keys.transaction_id from CHAR(16) (V4) to VARCHAR(64)
-- to match BallotBox.transaction_id (V25) and store full 64-character
-- uppercase SHA-256(cardBurnProof) deterministic receipt/idempotency hashes.
-- Also adds an index on transaction_id for fast offline-retry deduplication.

ALTER TABLE idempotency_keys ALTER COLUMN transaction_id TYPE VARCHAR(64);
CREATE INDEX IF NOT EXISTS idx_idem_tx_id ON idempotency_keys(transaction_id);
