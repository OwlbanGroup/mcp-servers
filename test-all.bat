@echo off
REM Test MCP inspector on available servers (requires .env keys)
echo Testing MCP Inspector on key servers...

REM Tavily (most reliable)
npx @modelcontextprotocol/inspector --config mcp.json --server tavily
if %errorlevel% neq 0 echo [WARN] Tavily test failed/missing key

REM Square (if key)
if defined ACCESS_TOKEN (
    npx @modelcontextprotocol/inspector --config mcp.json --server square
)

REM GitHub (if key)
if defined GITHUB_TOKEN (
    npx @modelcontextprotocol/inspector --config mcp.json --server github
)

echo Tests complete! Check outputs above.
pause
