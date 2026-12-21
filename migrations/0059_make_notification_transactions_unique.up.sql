-- PayPal can send the notification of a payment more than once, even at the same moment. payments-service relies on this
-- key to give the months of a payment only once.
-- LOCK=NONE lets payments be saved while the key is built, and fails at once if that weren't possible.

SET SESSION lock_wait_timeout = 10;

ALTER TABLE notifications
    ADD UNIQUE KEY notifications_transaction_id_unique (transaction_id),
    ALGORITHM=INPLACE, LOCK=NONE;
