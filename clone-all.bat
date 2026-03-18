@echo off
setlocal enabledelayedexpansion
if not exist "%~dp0repos" mkdir "%~dp0repos"
cd /d "%~dp0repos"
for %%r in (
  cloudflare/mcp-server-cloudflare
  tavily-ai/tavily-mcp
  elevenlabs/elevenlabs-mcp
  tinyfish-io/agentql-mcp
  getalby/mcp
  roychri/mcp-server-asana
  modelcontextprotocol/servers
  adhikasp/mcp-reddit
  square/square-mcp-server
  github/github-mcp-server
  cloudinary/asset-management-js
  browserbase/mcp-server-browserbase
) do (
  if exist %%r (
    echo Updating existing %%r...
    cd %%r && git pull origin main || git pull origin master && cd ..
  ) else (
    echo Cloning %%r...
    git clone -v https://github.com/%%r || echo Failed to clone %%r
  )
)
