-- Optional sample rows for testing without cloud storage / Snowpipe.
INSERT INTO DE_DEMO.RAW.ORDERS_RAW
  (ORDER_ID, CUSTOMER_ID, ORDER_DATE, ORDER_STATUS, ORDER_AMOUNT, SOURCE_FILE)
VALUES
  (1001, 501, '2026-01-05', 'COMPLETED', 125.50, 'sample_orders.csv'),
  (1002, 502, '2026-01-06', 'PENDING',    89.99, 'sample_orders.csv'),
  (1003, 501, '2026-01-07', 'COMPLETED', 240.00, 'sample_orders.csv');
