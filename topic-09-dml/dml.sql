-- ================================================================
-- SQL DML TEMPLATE (TOPIC 09)
-- ================================================================
-- WHAT SHOULD BE ADDED HERE:
-- 1) INSERT scripts for all required tables in your database.
-- 2) At least 10 records per table with meaningful, realistic values.
-- 3) UPDATE / DELETE scripts where they are relevant to business logic.
-- 4) If UPDATE / DELETE are not relevant for a table, add a short note
--    in documentation explaining why.
-- 5) Comments by section so the script is easy to read and run.
--
-- SCRIPT GOALS:
-- - Populate the database with usable test data.
-- - Validate constraints through realistic DML scenarios.
-- - Support the core functionality of your application.
--
-- RECOMMENDED ORDER:
-- 1) Reference data (lookups/dictionaries)
-- 2) Core entities
-- 3) Transactional data
-- 4) Optional UPDATE / DELETE checks
--
-- IMPORTANT:
-- - Use anonymized or privacy-safe sample data where possible.
-- - The script must execute in PostgreSQL.
-- - Submit this as one SQL file.
-- ================================================================

-- Add your DML below this line
-- Author: Smakula Khrystyna
-- Додавання 12 записів у таблицю members (дані клієнтів)
INSERT INTO fitness_center_management.members (member_id, first_name, last_name, email, phone, birth_date, registration_date)
VALUES 
(1, 'Khrystyna', 'Shevchenko', 'qwerty@gmail.com', '0981234455', '2000-12-12', '2025-10-25'),
(2, 'Anna', 'Franko', 'qwerty1@gmail.com', '0981234456', '2001-11-11', '2024-09-22'),
(3, 'Oleh', 'Zhuk', 'qwerty2@gmail.com', '0981234457', '2002-05-10', '2025-04-25'),
(4, 'Bohdan', 'Goroh', 'qwerty3@gmail.com', '0981234451', '2000-10-10', '2025-06-11'),
(5, 'Olha', 'Svysh', 'qwerty4@gmail.com', '0981234444', '2003-12-05', '2023-01-21'),
(6, 'Maksym', 'Koval', 'qwerty5@gmail.com', '0981234460', '1999-03-14', '2024-11-02'),
(7, 'Iryna', 'Melnyk', 'qwerty6@gmail.com', '0981234461', '1998-07-22', '2025-01-15'),
(8, 'Taras', 'Bondar', 'qwerty7@gmail.com', '0981234462', '1997-09-03', '2024-05-19'),
(9, 'Sofiia', 'Tkachenko', 'qwerty8@gmail.com', '0981234463', '2001-01-28', '2025-08-10'),
(10, 'Dmytro', 'Kravchuk', 'qwerty9@gmail.com', '0981234464', '1996-04-17', '2023-12-01'),
(11, 'Kateryna', 'Savchenko', 'qwerty10@gmail.com', '0981234465', '2002-08-09', '2025-02-20'),
(12, 'Andrii', 'Moroz', 'qwerty11@gmail.com', '0981234466', '1995-11-30', '2024-07-04');

-- Author: Smakula Khrystyna
-- Додавання перших 8 абонементів у таблицю memberships через VALUES
INSERT INTO fitness_center_management.memberships (membership_id, member_id, membership_type, start_date, end_date, price, status)
VALUES 
(1, 1, 'monthly', '2025-10-11', '2026-11-11', 200.00, 'expired'),
(2, 2, 'premium', '2026-10-01', '2026-12-31', 800.00, 'active'),
(3, 3, 'yearly', '2026-04-25', '2027-04-25', 2000.00, 'active'),
(4, 4, 'monthly', '2025-06-11', '2025-07-11', 200.00, 'expired'),
(5, 5, 'premium', '2026-11-01', '2027-02-01', 850.00, 'frozen'),
(6, 6, 'monthly', '2026-12-01', '2027-01-01', 220.00, 'active'),
(7, 7, 'yearly', '2025-01-15', '2026-01-15', 1900.00, 'expired'),
(8, 8, 'monthly', '2026-11-15', '2026-12-15', 220.00, 'expired');

-- Author: Smakula Khrystyna
-- Вставка 9-го абонемента через SELECT (підтягуємо member_id і дату реєстрації з members)
INSERT INTO fitness_center_management.memberships (membership_id, member_id, membership_type, start_date, end_date, price, status)
SELECT 9, member_id,
    'monthly'::fitness_center_management.membership_type_enum,
    registration_date,
    (registration_date + INTERVAL '1 month')::date,
    220.00,
    'active'::fitness_center_management.membership_status_enum
FROM fitness_center_management.members
WHERE email = 'qwerty8@gmail.com';

-- Author: Smakula Khrystyna
-- Вставка 10-го абонемента через SELECT (річний, +1 рік від реєстрації)
INSERT INTO fitness_center_management.memberships (membership_id, member_id, membership_type, start_date, end_date, price, status)
SELECT 10, member_id,
    'yearly'::fitness_center_management.membership_type_enum,
    registration_date,
    (registration_date + INTERVAL '1 year')::date,
    1950.00,
    'active'::fitness_center_management.membership_status_enum
FROM fitness_center_management.members
WHERE email = 'qwerty9@gmail.com';

-- Author: Smakula Khrystyna
-- Вставка 11-го абонемента через SELECT (преміум, заморожений, +3 місяці)
INSERT INTO fitness_center_management.memberships (membership_id, member_id, membership_type, start_date, end_date, price, status)
SELECT 11, member_id,
    'premium'::fitness_center_management.membership_type_enum,
    registration_date,
    (registration_date + INTERVAL '3 months')::date,
    850.00,
    'frozen'::fitness_center_management.membership_status_enum
FROM fitness_center_management.members
WHERE email = 'qwerty10@gmail.com';

-- Author: Smakula Khrystyna
-- Вставка 12-го абонемента через SELECT (місячний, прострочений)
INSERT INTO fitness_center_management.memberships (membership_id, member_id, membership_type, start_date, end_date, price, status)
SELECT 12, member_id,
    'monthly'::fitness_center_management.membership_type_enum,
    registration_date,
    (registration_date + INTERVAL '1 month')::date,
    200.00,
    'expired'::fitness_center_management.membership_status_enum
FROM fitness_center_management.members
WHERE email = 'qwerty11@gmail.com';

-- Author: Smakula Khrystyna
-- Оновлення статусу заморожених абонементів на active
UPDATE fitness_center_management.memberships SET status = 'active' WHERE status = 'frozen';

-- Author: Smakula Khrystyna
-- Продовження дати завершення для абонемента 6
UPDATE fitness_center_management.memberships SET end_date = '2027-01-31' WHERE membership_id = 6;

-- Author: Smakula Khrystyna
-- Перевірка обмеження на ціну (очікувана помилка через від'ємне значення)
--INSERT INTO fitness_center_management.memberships (membership_id, member_id, membership_type, start_date, end_date, price, status)
--VALUES (100, 1, 'monthly', '2026-10-01', '2026-11-01', -50.00, 'active');

-- Author: Smakula Khrystyna
-- Видалення простроченого абонемента з id 4 та вивід видаленого рядка
DELETE FROM fitness_center_management.memberships
WHERE membership_id = 4
  AND status = 'expired'
RETURNING *;

