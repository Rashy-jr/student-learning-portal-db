-- Run each transaction separately.
BEGIN;
UPDATE users SET is_active=is_active WHERE user_id=1;
COMMIT;

-- Demonstrate rollback (temporary change is cancelled).
BEGIN;
UPDATE users SET is_active=NOT is_active WHERE user_id=1;
ROLLBACK;
