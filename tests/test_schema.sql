INSERT INTO users (email) VALUES ('test@example.com');
INSERT INTO orders (user_id, total_amount) VALUES (1, 150.00);

DO $$
BEGIN
    IF (SELECT COUNT(*) FROM orders WHERE status = 'pending') <> 1 THEN
        RAISE EXCEPTION 'Expected exactly 1 pending order';
    END IF;
END $$;
