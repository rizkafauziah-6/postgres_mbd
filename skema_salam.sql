-- ==========================================
-- File: 01_schema_salam_mahasiswas.sql
-- Deskripsi: Membuat schema SALAM dan tabel mahasiswas
-- Pembuat: Rizka Aulia Fauziah
-- Tanggal: 2025-10-21
-- ==========================================


-- Buat schema SALAM
CREATE SCHEMA SALAM AUTHORIZATION postgres;

-- Buat tabel mahasiswas di dalam schema SALAM
CREATE TABLE SALAM.mahasiswas (
    id SERIAL PRIMARY KEY,
    nim VARCHAR(15) UNIQUE NOT NULL,
    nama VARCHAR(100) NOT NULL,
    umur INT CHECK (umur >= 17 AND umur <= 35),
    email VARCHAR(100) UNIQUE
);

INSERT INTO SALAM.mahasiswas (nim, nama, umur, email)
VALUES ('12345', 'Aisyah Zahra', 20, 'aisyah@example.com');

SELECT * FROM SALAM.mahasiswas;

