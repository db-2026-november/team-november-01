-- ================================================================
-- DATABASE ADMINISTRATION TEMPLATE (TOPIC 11)
-- ================================================================
-- WHAT SHOULD BE ADDED HERE:
-- 1) CREATE ROLE statements for at least 2 distinct roles.
--    Example roles: read-only analyst, read-write editor.
--
-- 2) GRANT statements assigning appropriate permissions to each role:
--    - Read-only role: GRANT SELECT ON ALL TABLES IN SCHEMA ...
--    - Read-write role: GRANT SELECT, INSERT, UPDATE, DELETE ...
--
-- 3) CREATE USER statements for at least 2 users.
--    Each user must be assigned to one of the defined roles.
--
-- 4) Comments before each section explaining the rationale:
--    - Why this role exists
--    - What access it should and should not have
--
-- RECOMMENDED ORDER:
-- 1) Roles + their GRANTs
-- 2) Users + GRANT ROLE TO USER
-- 3) Optional: REVOKE statements for fine-grained restrictions
-- 4) Optional cleanup block (commented out by default):
--    -- DROP USER ...; DROP ROLE ...;
--
-- IMPORTANT:
-- - Use explicit GRANT / REVOKE statements — do not rely on defaults.
-- - Roles must have meaningfully different permission levels.
-- - Script must execute in PostgreSQL without errors.
-- ================================================================

-- Add your script below this line
-- Author: Smakula Khrystyna
-- Створюємо дві ролі з різним рівнем доступу: для перегляду та для роботи з даними
CREATE ROLE readonly;
CREATE ROLE readwrite;

-- Створюємо користувачів і прив'язуємо їх до відповідних ролей
CREATE USER khrystyna WITH PASSWORD 'qwery123';
CREATE USER bohdan WITH PASSWORD 'qwerty456';

GRANT readonly TO khrystyna;
GRANT readwrite TO bohdan;

-- Даємо обом ролям доступ до самої схеми проєкту
GRANT USAGE ON SCHEMA fitness_center_management TO readonly;
GRANT USAGE ON SCHEMA fitness_center_management TO readwrite;

-- Для readonly залишаємо тільки перегляд потрібного view і базових полів клієнтів
GRANT SELECT ON fitness_center_management.v_frozen_memberships_check TO readonly;
GRANT SELECT (member_id, first_name, last_name) ON fitness_center_management.members TO readonly;

-- Для readwrite даємо повні права на роботу з таблицями клієнтів і абонементів
GRANT SELECT, INSERT, UPDATE, DELETE ON fitness_center_management.members TO readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON fitness_center_management.memberships TO readwrite;
GRANT SELECT ON fitness_center_management.v_frozen_memberships_check TO readwrite;

-- Одразу забираємо DELETE на абонементи, щоб випадково не видалили історію оплат і покупок
REVOKE DELETE ON fitness_center_management.memberships FROM readwrite;

-- Перевіряємо, які права реально видані в схемі
SELECT *
FROM information_schema.role_table_grants
WHERE table_schema = 'fitness_center_management';

SELECT grantee, table_name, privilege_type
FROM information_schema.role_table_grants
WHERE table_schema = 'fitness_center_management' AND grantee IN ('readonly', 'readwrite', 'khrystyna', 'bohdan');

-- Демонстрація відкликання всіх виданих прав (на випадок змін доступів або звільнення працівника)
REVOKE SELECT (member_id, first_name, last_name) ON fitness_center_management.members FROM readonly;
REVOKE SELECT ON fitness_center_management.v_frozen_memberships_check FROM readonly;

REVOKE SELECT, INSERT, UPDATE, DELETE ON fitness_center_management.members FROM readwrite;
REVOKE SELECT, INSERT, UPDATE ON fitness_center_management.memberships FROM readwrite;
REVOKE SELECT ON fitness_center_management.v_frozen_memberships_check FROM readwrite;

REVOKE ALL ON ALL TABLES IN SCHEMA fitness_center_management FROM readonly;
REVOKE ALL ON ALL TABLES IN SCHEMA fitness_center_management FROM readwrite;

REVOKE USAGE ON SCHEMA fitness_center_management FROM readonly;
REVOKE USAGE ON SCHEMA fitness_center_management FROM readwrite;

REVOKE readonly FROM khrystyna;
REVOKE readwrite FROM bohdan;

-- Очищення після тестування (залишено закоментованим за умовою завдання)
-- DROP USER IF EXISTS khrystyna;
-- DROP USER IF EXISTS bohdan;
-- DROP ROLE IF EXISTS readonly;
-- DROP ROLE IF EXISTS readwrite;

