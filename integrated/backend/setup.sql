-- =============================================================================
-- bankauth PostgreSQL Setup Script
-- Run this ONCE before starting the Spring Boot backend for the first time.
-- Spring Boot will auto-create all 4 tables on first startup.
-- This script only creates the database and seeds test customer data.
-- =============================================================================

-- -----------------------------------------------------------------------------
-- STEP 1: Create the database
-- Run this as the postgres superuser:
--   psql -U postgres -f setup.sql
-- Or run just this line first, then reconnect to bankauth:
-- -----------------------------------------------------------------------------

CREATE DATABASE bankauth;

-- Now connect to the bankauth database before running the rest:
\c bankauth;

-- -----------------------------------------------------------------------------
-- STEP 2: Let Spring Boot create the tables
-- Start the Spring Boot app once:
--   cd hybrid-auth-2.0-Auth && ./mvnw spring-boot:run
-- It will auto-create these 4 tables:
--   customer, auth_session, otp_session, qr_token
-- Stop the app (Ctrl+C), then come back and run STEP 3 below.
-- -----------------------------------------------------------------------------

-- -----------------------------------------------------------------------------
-- STEP 3: Seed test customers
-- Paste this block into psql after Spring Boot has created the tables.
-- OTPs are sent via fast2sms in production; for local testing use any 6-digit
-- OTP if you stub the SMS call, or check the backend console log.
-- -----------------------------------------------------------------------------

INSERT INTO customer (customer_id, name, phone_number, dob, pan, whatsapp_enabled)
VALUES
  (1001, 'Ramesh Sharma',   '9876543210', '15/08/1985', 'ABCPS1234R', true),
  (1002, 'Priya Mehta',     '9123456780', '22/03/1990', 'PQRPM5678T', false),
  (1003, 'Arjun Patel',     '9988776655', '10/11/1978', 'LMNAP9012K', false),
  (1004, 'Sunita Verma',    '8765432109', '05/06/1995', 'XYZVE3456W', true),
  (1005, 'Kiran Bose',      '7654321098', '30/01/1982', 'GHIKB7890M', false)
ON CONFLICT (customer_id) DO NOTHING;

-- =============================================================================
-- REFERENCE: Table structures Spring Boot will create automatically
-- (shown here for reference only — do NOT run CREATE TABLE manually)
-- =============================================================================

/*
TABLE: customer
  customer_id       BIGINT PRIMARY KEY
  name              VARCHAR
  phone_number      VARCHAR
  dob               VARCHAR   -- format: DD/MM/YYYY
  pan               VARCHAR   -- uppercase, e.g. ABCPS1234R
  whatsapp_enabled  BOOLEAN

TABLE: auth_session
  session_token     VARCHAR PRIMARY KEY
  phone_number      VARCHAR
  status            VARCHAR   -- values: INITIATED, APPROVED, EXPIRED
  customer_id       BIGINT
  created_at        BIGINT    -- epoch ms
  expires_at        BIGINT    -- epoch ms
  journey_id        VARCHAR
  journey_expires_at BIGINT
  device            VARCHAR
  location          VARCHAR
  version           BIGINT    -- optimistic lock

TABLE: otp_session
  session_token     VARCHAR PRIMARY KEY
  customer_id       BIGINT
  phone_number      VARCHAR
  journey_id        VARCHAR
  status            VARCHAR   -- INITIATED | APPROVED | EXPIRED | USED
  otp_hash          VARCHAR   -- SHA-256 of the OTP (never plain-text)
  created_at        BIGINT
  expires_at        BIGINT
  journey_expires_at BIGINT
  version           BIGINT

TABLE: qr_token
  qr_id             VARCHAR PRIMARY KEY
  journey_id        VARCHAR
  journey_name      VARCHAR
  created_at        BIGINT
  expires_at        BIGINT
  journey_expires_at BIGINT
  user_agent        VARCHAR
  token_type        VARCHAR
  auth_type         VARCHAR
  status            VARCHAR   -- PENDING | APPROVED | EXPIRED | DENIED
  approval_status   VARCHAR
  customer_id       BIGINT
  device_id         VARCHAR
  location          VARCHAR
  version           BIGINT
*/
