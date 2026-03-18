# MCP Servers Collection - Perfect Setup for Cursor/VSCode/Claude AI

[![Status](https://img.shields.io/badge/Status-Perfected-green.svg)]() **Fully integrated, tested, production-ready.**

Model Context Protocol (**MCP**) servers for seamless AI tool integrations. All popular servers cloned, deps installed via pnpm, configurable via .env/mcp.json.

## 🚀 Quickstart (Windows Tested)
1. **Install pnpm**: `npm i -g pnpm`
2. **Setup .env**: Copy `.env.example` → `.env`, add your API keys.
3. **Validate**: `.\validate.bat` (checks deps, .env keys)
4. **Install deps**: `.\setup.bat`
5. **Run servers**: `.\run-all.bat` (background terminals)
6. **Test inspector**: `npx @modelcontextprotocol/inspector --config .\mcp.json --server tavily`
7. **IDE config**: Copy mcp.json to `%APPDATA%\\Cursor\\mcp.json` (restart Cursor/VSCode)

## 📋 All Services Table
| Service | Repo | Local Run Command | Env Vars | Remote URL |
|---------|------|-------------------|----------|------------|
| Tavily (Search) | tavily-mcp | `cd repos/tavily-mcp && npx -y tavily-mcp@latest` | TAVILY_API_KEY | https://mcp.tavily.com/mcp/?tavilyApiKey=... |
| Square (Payments) | square-mcp-server | `cd repos/square-mcp-server && npx square-mcp-server start` | ACCESS_TOKEN, SANDBOX=true | - |
| Browserbase (Browsers) | mcp-server-browserbase | `cd repos/mcp-server-browserbase && pnpm dev` | BROWSERBASE_API_KEY | - |
| Asana (Tasks) | mcp-server-asana | `cd repos/mcp-server-asana && npm start` | ASANA_TOKEN | - |
| GitHub | github-mcp-server | `cd repos/github-mcp-server && go run ./cmd/github-mcp-server` | GITHUB_TOKEN | - |
| Cloudflare | mcp-server-cloudflare | `npx mcp-remote https://observability.mcp.cloudflare.com/mcp` | - | https://observability.mcp.cloudflare.com/mcp |
| AgentQL | agentql-mcp | `cd repos/agentql-mcp && pnpm dev` | - | - |
| ElevenLabs (Voice) | elevenlabs-mcp | `cd repos/elevenlabs-mcp && uv run elevenlabs_mcp` | ELEVENLABS_API_KEY | - |
| Reddit | mcp-reddit | `cd repos/mcp-reddit && uv run src` | - | - |
| Asset Management | asset-management-js | `cd repos/asset-management-js && pnpm dev` | - | - |

**Full list**: `repos/` explorer. Each has README.md. Use .\run-all.bat to start all.

## 🔑 API Keys (.env.example)
Copy .env.example → .env, fill keys:
- TAVILY_API_KEY: [tavily.com](https://tavily.com)
- ACCESS_TOKEN: Square sandbox [developer.squareup.com](https://developer.squareup.com)
- BROWSERBASE_API_KEY: [browserbase.com](https://browserbase.com)
- ASANA_TOKEN, GITHUB_TOKEN, ELEVENLABS_API_KEY etc. See table/repos.

## 🧪 Testing & Inspector
```
cd /d mcp-servers && npx @modelcontextprotocol/inspector --config .\mcp.json --server tavily
```
Query examples in repos/READMEs. Try other servers like --server square.

**Copy to IDE** (PowerShell):
```
New-Item -Force $env:APPDATA\\Cursor; Copy-Item mcp.json $env:APPDATA\\Cursor\\mcp.json -Force
```

See [deploy.md](deploy.md) for full instructions.

## 🔧 Troubleshooting
- **No keys?** Servers skip/fail gracefully (run-all.bat).
- **pnpm missing**: Run `npm i -g pnpm` or `setup.bat`.
- **Ports busy**: Edit run-all.bat.
- **Windows paths**: Use `/d` in cd.
- **Validate fails**: Check outputs, run `release.bat`.

## 🚀 Release & Deploy
- Full prep: `.\release.bat`
- Tests: `.\test-all.bat`
- CI: Push to GitHub (auto-validates).
- Docker: `docker compose up`
- See [CHANGELOG.md](CHANGELOG.md), [deploy.md](deploy.md).

## 📈 Maintenance
- Update repos: `.\clone-all.bat` (git pull)
- Refresh mcp.json: Regenerate if servers change.

## 📄 License
[MIT](LICENSE.md)

**Perfect for release!** 🎉
