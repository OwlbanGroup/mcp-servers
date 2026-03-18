@echo off
title MCP Servers - Release Preparation
echo ========================================
echo MCP Release - Full validation + setup + test
echo ========================================

call validate.bat
if %errorlevel% neq 0 exit /b 1

call setup.bat

call clone-all.bat

echo [+] Starting test-all.bat...
call test-all.bat

echo [+] Release ready! Zip project or git commit.
echo Run: npx @modelcontextprotocol/inspector --config mcp.json --server tavily
pause
