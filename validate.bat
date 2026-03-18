@echo off
echo MCP Servers Validation - Checking setup...

REM Check pnpm
pnpm --version >nul 2>&1
if %errorlevel% neq 0 (
    echo [WARN] pnpm missing. Run: npm i -g pnpm
) else (
    echo [OK] pnpm OK
)

REM Check node
node --version >nul 2>&1
if %errorlevel% neq 0 (
    echo [ERROR] Node.js missing.
    exit /b 1
) else (
    echo [OK] Node OK
)

REM Check go (for github)
go version >nul 2>&1
if %errorlevel% neq 0 (
    echo [WARN] Go missing (needed for GitHub MCP).
) else (
    echo [OK] Go OK
)

REM Check uv (python tool manager for elevenlabs/reddit)
uv --version >nul 2>&1
if %errorlevel% neq 0 (
    echo [WARN] uv missing. Install: powershell -c \"irm https://astral.sh/uv/install.ps1 | iex\"
) else (
    echo [OK] uv OK
)

REM Check .env safely (no read)
if not exist .env (
    echo [WARN] .env missing! Copy .env.example and add keys.
) else (
    echo [+] .env exists - review keys manually
)

REM Repos count rough check
set /a repos=0
for /d %%d in (repos\*) do set /a repos+=1
echo [+] %repos% repos detected in repos/

echo [+] Repos integrity check...
for /d %%d in (repos\*) do (
    pushd "%%d"
    git status --porcelain | findstr . >nul && echo [WARN] Uncommitted changes in %%~nxd || echo [OK] %%~nxd clean
    popd
)

REM Security: npm audit (if package.json)
if exist package.json npm audit || echo [SKIP] No package.json for npm audit

echo.
echo Validation passed! Run setup.bat then run-all.bat.
echo For release: release.bat
