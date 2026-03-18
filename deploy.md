# Deployment Guide

## IDE (Cursor/VSCode)
Copy `mcp.json` to `%APPDATA%/Cursor/mcp.json` or `%APPDATA%/Code/User/mcp.json`. Restart.

## Docker Prod
1. `docker-compose up -d`
2. Access via http://localhost (nginx proxy).

## VPS/PM2 (Node servers)
1. `npm i -g pm2`
2. `pm2 start ecosystem.config.js` (create per-server).

## GitHub Release
Run `release.bat` → commit → `gh release create v1.0.0`.
