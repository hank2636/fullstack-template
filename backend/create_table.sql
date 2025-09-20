-- =============================================
-- create_table.sql
-- 個人形象網站 PostgreSQL 資料表建立
-- =============================================

-- 建立 schema
CREATE SCHEMA IF NOT EXISTS app;

-- =============================================
-- 1. case_studies (作品案例)
-- =============================================
CREATE TABLE IF NOT EXISTS app.case_studies (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    media_url TEXT,
    category VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =============================================
-- 2. gallery (輪播圖 / 生活照)
-- =============================================
CREATE TABLE IF NOT EXISTS app.gallery (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    image_url TEXT NOT NULL,
    order_idx INT DEFAULT 0
);

-- =============================================
-- 3. notes (個人筆記 / HackMD 連結)
-- =============================================
CREATE TABLE IF NOT EXISTS app.notes (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    url TEXT NOT NULL,
    tags JSONB DEFAULT '[]'::JSONB
);

-- =============================================
-- 4. contacts (聯絡表單提交)
-- =============================================
CREATE TABLE IF NOT EXISTS app.contacts (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    message TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address INET,
    is_spam BOOLEAN DEFAULT FALSE
);
