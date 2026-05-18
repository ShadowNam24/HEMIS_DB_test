-- =============================================
-- MASTER SCRIPT: Reset toàn bộ Database HEMIS
-- PostgreSQL Version
-- Xóa tất cả tables, functions, views rồi tạo lại mới
-- =============================================

\echo '=============================================='
\echo ' HEMIS DATA WAREHOUSE - DATABASE RESET'
\echo '=============================================='
\echo ''
\echo 'CANH BAO: Script nay se XOA TOAN BO du lieu!'
\echo ''

-- ============================================
-- BƯỚC 1: XÓA TẤT CẢ VIEWS
-- ============================================
\echo 'Buoc 1: Xoa tat ca VIEWS...'

DO $$
DECLARE
    r RECORD;
BEGIN
    FOR r IN (SELECT viewname FROM pg_views WHERE schemaname = 'public') LOOP
        EXECUTE 'DROP VIEW IF EXISTS ' || quote_ident(r.viewname) || ' CASCADE';
    END LOOP;
END $$;

\echo 'Hoan thanh xoa VIEWS!'

-- ============================================
-- BƯỚC 2: XÓA TẤT CẢ FUNCTIONS
-- ============================================
\echo 'Buoc 2: Xoa tat ca FUNCTIONS...'

DO $$
DECLARE
    r RECORD;
BEGIN
    FOR r IN (
        SELECT p.proname, pg_get_function_identity_arguments(p.oid) as args
        FROM pg_proc p
        JOIN pg_namespace n ON p.pronamespace = n.oid
        WHERE n.nspname = 'public' AND p.prokind = 'f'
    ) LOOP
        EXECUTE 'DROP FUNCTION IF EXISTS ' || quote_ident(r.proname) || '(' || r.args || ') CASCADE';
    END LOOP;
END $$;

\echo 'Hoan thanh xoa FUNCTIONS!'

-- ============================================
-- BƯỚC 3: XÓA TẤT CẢ TABLES
-- ============================================
\echo 'Buoc 3: Xoa tat ca TABLES...'

DO $$
DECLARE
    r RECORD;
BEGIN
    FOR r IN (SELECT tablename FROM pg_tables WHERE schemaname = 'public') LOOP
        EXECUTE 'DROP TABLE IF EXISTS ' || quote_ident(r.tablename) || ' CASCADE';
    END LOOP;
END $$;

\echo 'Hoan thanh xoa TABLES!'

-- ============================================
-- BƯỚC 4: KHỞI TẠO LẠI TỪ ĐẦU
-- ============================================
\echo ''
\echo '=============================================='
\echo ' BAT DAU KHOI TAO LAI DATABASE'
\echo '=============================================='
\echo ''

\i sql_pg/init_all.sql

\echo ''
\echo '=============================================='
\echo ' HOAN THANH RESET DATABASE WAREHOUSE!'
\echo '=============================================='