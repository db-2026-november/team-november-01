-- ================================================================
-- SQL VIEWS TEMPLATE (TOPIC 10)
-- ================================================================
-- WHAT SHOULD BE ADDED HERE:
-- 1) CREATE VIEW scripts for required view types:
--    - Horizontal view (select specific columns)
--    - Vertical view (filter specific rows)
--    - Mixed view (columns + row filters)
--    - Join-based view (multiple tables)
--    - Subquery-based view
--    - UNION-based view
--    - View based on another view
--    - Updatable view with WITH CHECK OPTION
--
-- 2) Comments before each view explaining:
--    - Purpose of the view
--    - How it supports your project design
--
-- 3) Optional demo SELECT statements to show view output.
--
-- RECOMMENDED ORDER:
-- 1) Simple views (horizontal / vertical / mixed)
-- 2) Join and subquery views
-- 3) UNION and layered views
-- 4) CHECK OPTION view
--
-- IMPORTANT:
-- - Script must execute in PostgreSQL without errors.
-- - Keep naming consistent and readable.
-- - Submit all views in this single SQL file.
-- ================================================================

-- Add your CREATE VIEW statements below this line

-- Author: Smakula Khrystyna
-- 1. Horizontal view: залишаємо тільки базові контактні дані клієнтів.
CREATE OR REPLACE VIEW fitness_center_management.v_members_contacts AS 
SELECT member_id, first_name, last_name, email, phone
FROM fitness_center_management.members;

-- 2. Vertical view: вибираємо всі колонки, але фільтруємо рядки лише за активним статусом.
CREATE OR REPLACE VIEW fitness_center_management.v_memberships_active AS 
SELECT *
FROM fitness_center_management.memberships
WHERE status = 'active';

-- 3. Mixed view: поєднання вибору потрібних колонок і фільтрації рядків.
CREATE OR REPLACE VIEW fitness_center_management.v_active_members_mixed AS
SELECT DISTINCT m.member_id, m.first_name, m.last_name, m.email, m.phone
FROM fitness_center_management.members AS m
JOIN fitness_center_management.memberships AS ms
ON ms.member_id = m.member_id
WHERE ms.status = 'active';

-- 4. Join view: показує зв'язок між клієнтом і всіма його абонементами.
CREATE OR REPLACE VIEW fitness_center_management.v_member_memberships_join AS
SELECT m.member_id, m.first_name, m.last_name, ms.membership_id, ms.membership_type, ms.status, ms.start_date, ms.end_date, ms.price
FROM fitness_center_management.members AS m
JOIN fitness_center_management.memberships AS ms
ON ms.member_id = m.member_id;

-- 5. View із підзапитом: виводить абонементи дорожчі за середню ціну по таблиці.
CREATE OR REPLACE VIEW fitness_center_management.v_above_avg_memberships AS 
SELECT membership_id, member_id, membership_type, price, status
FROM fitness_center_management.memberships
WHERE price > (
  SELECT AVG(price)
  FROM fitness_center_management.memberships
);

-- 6. View з UNION ALL: ділить абонементи на поточні ('active') та неактивні ('expired', 'frozen').
CREATE OR REPLACE VIEW fitness_center_management.v_memberships_timeline_union AS 
SELECT membership_id, member_id, membership_type, end_date, 'current_or_active' AS period_group
FROM fitness_center_management.memberships
WHERE status = 'active'
UNION ALL
SELECT membership_id, member_id, membership_type, end_date, 'past_or_inactive' AS period_group
FROM fitness_center_management.memberships
WHERE status IN ('expired', 'frozen');

-- 7. View поверх іншого view: підсумовує кількість абонементів і загальну суму витрат кожного клієнта.
CREATE OR REPLACE VIEW fitness_center_management.v_member_spend_summary AS 
SELECT member_id, first_name, last_name, COUNT(membership_id) AS memberships_count, SUM(price) AS total_spent
FROM fitness_center_management.v_member_memberships_join
GROUP BY member_id, first_name, last_name;

-- 8. View з WITH CHECK OPTION: дозволяє змінювати через view лише записи зі статусом 'frozen'.
CREATE OR REPLACE VIEW fitness_center_management.v_frozen_memberships_check AS
SELECT membership_id, member_id, membership_type, start_date, end_date, price, status
FROM fitness_center_management.memberships
WHERE status = 'frozen'
WITH LOCAL CHECK OPTION;
