@echo off
title MCP Servers - run-all.bat (Enhanced)
color 0A
echo ========================================
echo MCP Servers - Auto-Launching All (Enhanced)
echo Fill .env first! (copied from .env.example)
echo ========================================

REM Load .env safely
if exist .env (
    for /f "tokens=1,2 delims==" %%a in (.env) do set "%%a=%%b"
    echo [+] .env loaded successfully
) else (
    echo [!] .env missing - create from .env.example
)

REM Tavily
start "Tavily" cmd /k "cd repos\\tavily-mcp && npx -y tavily-mcp@latest"
echo [STARTED] Tavily (needs TAVILY_API_KEY)

REM Square
start "Square" cmd /k "set ACCESS_TOKEN=%ACCESS_TOKEN% && set SANDBOX=true && cd repos\\square-mcp-server && npx square-mcp-server start"
echo [STARTED] Square (needs ACCESS_TOKEN)

REM Browserbase (pnpm)
if "%BROWSERBASE_API_KEY%"=="" (
    echo [SKIP] Browserbase - missing BROWSERBASE_API_KEY
) else (
    start "Browserbase" cmd /k "set BROWSERBASE_API_KEY=%BROWSERBASE_API_KEY% && cd repos\\mcp-server-browserbase && pnpm dev"
    echo [STARTED] Browserbase
)

REM Asana
start "Asana" cmd /k "set ASANA_TOKEN=%ASANA_TOKEN% && cd repos\\mcp-server-asana && npm start"
echo [STARTED] Asana (needs ASANA_TOKEN)

REM GitHub Go
if exist "repos\\github-mcp-server\\go.mod" (
    cd /d repos\\github-mcp-server && if exist "go.exe" (
        if not "%GITHUB_TOKEN%"=="" (
            start "GitHub" cmd /k "set GITHUB_TOKEN=%GITHUB_TOKEN% && go run ./cmd/github-mcp-server"
            echo [+] STARTED GitHub
        ) else (
            echo [-] SKIP GitHub - missing GITHUB_TOKEN
        )
    ) else (
        echo [-] SKIP GitHub - go.mod missing or no go.exe, run setup.bat / install Go
    )
    cd /d %~dp0
)

REM Cloudflare Remote
start "Cloudflare" cmd /k "npx mcp-remote https://observability.mcp.cloudflare.com/mcp"
echo [STARTED] Cloudflare Remote (no env needed)

REM AgentQL
if exist "repos\\agentql-mcp\\package.json" (
    start "AgentQL" cmd /k "cd repos\\agentql-mcp && pnpm dev"
    echo [STARTED] AgentQL
) else (
    echo [SKIP] AgentQL - run setup.bat
)

REM Assets
if exist "repos\\asset-management-js\\package.json" (
    start "Assets" cmd /k "cd repos\\asset-management-js && pnpm dev"
    echo [STARTED] Assets
) else (
    echo [SKIP] Assets - run setup.bat
)

REM ElevenLabs (uv check)
if exist "repos\\elevenlabs-mcp\\uv.lock" (
    if not "%ELEVENLABS_API_KEY%"=="" (
        start "ElevenLabs" cmd /k "cd /d repos\\elevenlabs-mcp && set ELEVENLABS_API_KEY=%ELEVENLABS_API_KEY% && uv run elevenlabs_mcp"
        echo [+] STARTED ElevenLabs
    ) else (
        echo [-] SKIP ElevenLabs - missing ELEVENLABS_API_KEY
    )
) else (
    echo [-] SKIP ElevenLabs - run setup.bat first
)

REM Reddit (uv check)
if exist "repos\\mcp-reddit\\uv.lock" (
    start "Reddit" cmd /k "cd /d repos\\mcp-reddit && uv run src"
    echo [+] STARTED Reddit
) else (
    echo [-] SKIP Reddit - run setup.bat first
)

echo ========================================
echo All servers launched in background terminals!
echo Test: npx @modelcontextprotocol/inspector --config .\mcp.json --server tavily
echo Logs: Check each terminal window.
echo ========================================
echo Press any key to close this window...
pause >nul
