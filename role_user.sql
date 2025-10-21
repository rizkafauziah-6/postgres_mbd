-- ==========================================
-- File: 01_schema_salam_mahasiswas.sql
-- Deskripsi: Membuat Roles user
-- Pembuat: Rizka Aulia Fauziah
-- Tanggal: 2025-10-21
-- ==========================================
-- ==========================================
-- File: 02_create_roles_and_users.sql
-- Deskripsi: Membuat user dan role untuk proyek SALAM
-- Pembuat: Rizka Aulia Fauziah
-- Tanggal: 2025-10-21
-- ==========================================

-- 1️⃣ Buat user (role) baru
CREATE ROLE backend_dev LOGIN PASSWORD 'backend075';
CREATE ROLE bi_dev LOGIN PASSWORD 'bi075';
CREATE ROLE data_engineer LOGIN PASSWORD 'engineer075';

-- 2️⃣ Hak akses backend_dev: CRUD semua tabel
GRANT CONNECT ON DATABASE postgres TO backend_dev;
GRANT USAGE ON SCHEMA SALAM TO backend_dev;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA SALAM TO backend_dev;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA SALAM TO backend_dev;
ALTER DEFAULT PRIVILEGES IN SCHEMA SALAM GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO backend_dev;

-- 3️⃣ Hak akses bi_dev: hanya SELECT (read-only)
GRANT CONNECT ON DATABASE postgres TO bi_dev;
GRANT USAGE ON SCHEMA SALAM TO bi_dev;
GRANT SELECT ON ALL TABLES IN SCHEMA SALAM TO bi_dev;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA SALAM TO backend_dev;
ALTER DEFAULT PRIVILEGES IN SCHEMA SALAM GRANT SELECT ON TABLES TO bi_dev;

-- 4️⃣ Hak akses data_engineer: CREATE, ALTER, DROP, CRUD semua tabel
GRANT CONNECT ON DATABASE postgres TO data_engineer;
GRANT USAGE, CREATE ON SCHEMA SALAM TO data_engineer;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA SALAM TO data_engineer;
GRANT ALL ON ALL SEQUENCES IN SCHEMA SALAM TO data_engineer;
ALTER DEFAULT PRIVILEGES IN SCHEMA SALAM GRANT ALL ON TABLES TO data_engineer;
