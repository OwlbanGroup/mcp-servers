@echo off
REM MCP Servers Setup Script - Run from mcp-servers/
REM Handles Node repos (npm install where possible), Python uv/pip, notes for others
REM Usage: .\setup.bat
REM Note: API keys in .env files manually after.

echo [+] Checking/Installing pnpm globally...
npm install -g pnpm >nul 2>&1
if %errorlevel% neq 0 (
    echo [!] pnpm install failed, manual: npm i -g pnpm
) else (
    echo [+] pnpm ready
)
echo [+] Setting up MCP servers deps...
echo.


REM Node.js repos (common: npm/pnpm)
for %%d in (repos\mcp-server-* repos\square-mcp-server repos\tavily-mcp repos\agentql-mcp repos\mcp repos\mcp-server-browserbase repos\mcp-server-asana) do (
    if exist "%%d\package.json" (
        echo Installing Node deps for %%d...
        cd /d "%%d"
        call npm install
        cd /d ..\..
    ) else if exist "%%d\pnpm-lock.yaml" (
        echo pnpm install for %%d...
        cd /d "%%d"
        call pnpm install
        cd /d ..\..
    ) else (
        echo Skipping %%d (no package.json/pnpm-lock)
    )
)

REM Python/uv repos
for %%d in (repos\elevenlabs-mcp repos\mcp-reddit) do (
    if exist "%%d\uv.lock" (
        echo uv sync for %%d...
        cd /d "%%d"
        call uv sync
        cd /d ..\..
    ) else if exist "%%d\pyproject.toml" (
        echo pip install -e . for %%d...
        cd /d "%%d"
        call pip install -e .
        cd /d ..\..
    )
)

REM Go (github-mcp)
if exist "repos\github-mcp-server\go.mod" (
    echo Go tidy for github-mcp-server...
    cd /d "repos\github-mcp-server"
    call go mod tidy
    cd /d ..\..
)

REM Cloudflare monorepo special (pnpm)
if exist "repos\mcp-server-cloudflare\pnpm-workspace.yaml" (
    echo pnpm install for Cloudflare monorepo...
    cd /d "repos\mcp-server-cloudflare"
    call pnpm install
    cd /d ..\..
)

REM servers monorepo (Node)
if exist "repos\servers\package.json" (
    echo npm install for servers/...
    cd /d "repos\servers"
    call npm install
    cd /d ..\..
)

echo Setup complete! Edit .env files with API keys, then run servers e.g. npx square-mcp-server start
pause

