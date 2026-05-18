@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion
title HEMIS Database Setup

:: =============================================
:: HEMIS Data Warehouse - Database Setup Script
:: Tu dong tao hoac reset database PostgreSQL
:: =============================================

echo.
echo ==============================================
echo  HEMIS DATA WAREHOUSE - Database Setup
echo ==============================================
echo.

:: =============================================
:: CHON NEN TANG CO SO DU LIEU
:: =============================================

echo Chon nen tang Co so du lieu:
echo.
echo   1. PostgreSQL (sql_pg)
echo   2. Thoat
echo.

set /p "PLATFORM_CHOICE=Nhap lua chon (1-2): "

if "!PLATFORM_CHOICE!"=="1" goto POSTGRES_SETUP
if "!PLATFORM_CHOICE!"=="2" goto EXIT

echo [ERROR] Lua chon khong hop le!
pause
exit /b 1

:POSTGRES_SETUP
echo.
echo [INFO] Dang thiet lap cho PostgreSQL...
echo.

:: Kiem tra psql co san khong
where psql >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Khong tim thay 'psql'. Vui long cai dat PostgreSQL va them vao PATH.
    echo.
    echo Huong dan:
    echo   1. Cai dat PostgreSQL tu https://www.postgresql.org/download/windows/
    echo   2. Them duong dan bin cua PostgreSQL vao bien moi truong PATH
    echo      Vi du: C:\Program Files\PostgreSQL\16\bin
    echo.
    pause
    exit /b 1
)

echo [OK] Da tim thay psql!
echo.

:: =============================================
:: NHAP THONG TIN KET NOI
:: =============================================

echo Nhap thong tin ket noi PostgreSQL:
echo (Nhan Enter de su dung gia tri mac dinh)
echo.

:: Ten dang nhap
set "DEFAULT_USER=postgres"
set /p "DB_USER=  Username (mac dinh: %DEFAULT_USER%): "
if "!DB_USER!"=="" set "DB_USER=%DEFAULT_USER%"

:: Mat khau
set /p "DB_PASS=  Password: "

:: Dia chi may chu
set "DEFAULT_HOST=localhost"
set /p "DB_HOST=  Host (mac dinh: %DEFAULT_HOST%): "
if "!DB_HOST!"=="" set "DB_HOST=%DEFAULT_HOST%"

:: Cong ket noi
set "DEFAULT_PORT=5432"
set /p "DB_PORT=  Port (mac dinh: %DEFAULT_PORT%): "
if "!DB_PORT!"=="" set "DB_PORT=%DEFAULT_PORT%"

:: Ten database
set "DEFAULT_DB=warehouse"
set /p "DB_NAME=  Ten database (mac dinh: %DEFAULT_DB%): "
if "!DB_NAME!"=="" set "DB_NAME=%DEFAULT_DB%"

echo.

:: Thiet lap bien moi truong mat khau
set "PGPASSWORD=%DB_PASS%"
set "PGCLIENTENCODING=UTF8"

:: =============================================
:: KIEM TRA KET NOI
:: =============================================

echo [INFO] Dang kiem tra ket noi...
psql -h %DB_HOST% -p %DB_PORT% -U %DB_USER% -d postgres -c "SELECT 1;" >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Khong the ket noi den PostgreSQL server!
    echo Vui long kiem tra lai thong tin ket noi.
    echo.
    pause
    exit /b 1
)
echo [OK] Ket noi thanh cong!
echo.

:: =============================================
:: HIEN THI MENU
:: =============================================

echo Chon che do:
echo.
echo   1. Tao database moi (Create)
echo   2. Reset database (Xoa va tao lai)
echo   3. Chi chay init script (Database da ton tai)
echo   4. Thoat
echo.

set /p "CHOICE=Nhap lua chon (1-4): "

:: =============================================
:: XU LY LUA CHON
:: =============================================

if "!CHOICE!"=="1" goto CREATE
if "!CHOICE!"=="2" goto RESET
if "!CHOICE!"=="3" goto INIT_ONLY
if "!CHOICE!"=="4" goto EXIT
echo [ERROR] Lua chon khong hop le!
pause
exit /b 1

:CREATE
:: Kiem tra database da ton tai chua
echo.
echo [INFO] Dang kiem tra database...
set "DB_EXISTS="
for /f "tokens=*" %%i in ('psql -h !DB_HOST! -p !DB_PORT! -U !DB_USER! -d postgres -t -A -c "SELECT 1 FROM pg_database WHERE datname = '!DB_NAME!';" 2^>nul') do set "DB_EXISTS=%%i"
if "!DB_EXISTS!"=="1" (
    echo [ERROR] Database '!DB_NAME!' da ton tai!
    echo Vui long chon che do Reset [2] hoac doi ten database.
    echo.
    pause
    exit /b 1
)
goto CREATE_DB

:RESET
echo.
echo ==============================================
echo  CANH BAO: Ban sap xoa toan bo du lieu
echo  trong database '!DB_NAME!'!
echo ==============================================
echo.
set /p "CONFIRM=Nhap 'YES' de xac nhan: "
if not "!CONFIRM!"=="YES" (
    echo [INFO] Da huy thao tac reset.
    pause
    exit /b 0
)

:: Ngat ket noi va xoa database
echo.
echo [INFO] Dang ngat ket noi den database...
psql -h !DB_HOST! -p !DB_PORT! -U !DB_USER! -d postgres -c "SELECT pg_terminate_backend(pid) FROM pg_stat_activity WHERE datname = '!DB_NAME!' AND pid <> pg_backend_pid();" >nul 2>&1

echo [INFO] Dang xoa database '!DB_NAME!'...
psql -h !DB_HOST! -p !DB_PORT! -U !DB_USER! -d postgres -c "DROP DATABASE IF EXISTS !DB_NAME!;" >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Khong the xoa database!
    pause
    exit /b 1
)
echo [OK] Da xoa database thanh cong!
goto CREATE_DB

:CREATE_DB
echo [INFO] Dang tao database '!DB_NAME!'...
psql -h !DB_HOST! -p !DB_PORT! -U !DB_USER! -d postgres -c "CREATE DATABASE !DB_NAME! ENCODING 'UTF8';" >nul 2>&1
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] Khong the tao database!
    pause
    exit /b 1
)
echo [OK] Da tao database '!DB_NAME!' thanh cong!
goto RUN_INIT

:INIT_ONLY
:: Check if database exists
echo.
echo [INFO] Dang kiem tra database...
set "DB_EXISTS="
for /f "tokens=*" %%i in ('psql -h !DB_HOST! -p !DB_PORT! -U !DB_USER! -d postgres -t -A -c "SELECT 1 FROM pg_database WHERE datname = '!DB_NAME!';" 2^>nul') do set "DB_EXISTS=%%i"
if not "!DB_EXISTS!"=="1" (
    echo [ERROR] Database '!DB_NAME!' chua ton tai!
    echo Vui long chon che do Create [1] de tao database moi.
    echo.
    pause
    exit /b 1
)
goto RUN_INIT

:RUN_INIT
echo.
echo [INFO] Dang chay init_all.sql...
echo [INFO] Day la qua trinh tao tables, functions, views. Vui long cho doi...
echo.

:: Chuyen den thu muc script
cd /d "%~dp0"

:: Chay init script
psql -q -h !DB_HOST! -p !DB_PORT! -U !DB_USER! -d !DB_NAME! -f sql_pg\init_all.sql

if %ERRORLEVEL% EQU 0 (
    echo.
    echo [OK] Da khoi tao database thanh cong!
) else (
    echo.
    echo [ERROR] Co loi xay ra khi khoi tao database!
)
goto END

:EXIT
echo [INFO] Da thoat.
exit /b 0

:END
echo.
pause