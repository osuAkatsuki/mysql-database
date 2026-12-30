-- Records what a migration gets that doesn't set a timeout of its own.
CREATE TABLE recorded AS SELECT @@SESSION.lock_wait_timeout AS lock_wait_timeout;
