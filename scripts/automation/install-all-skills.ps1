Write-Host "🚀 开始全局安装 20 个 OpenClaw 技能（新方式）..." -ForegroundColor Green
Write-Host "⏳ 这可能需要几分钟，请耐心等待..." -ForegroundColor Yellow

$ErrorActionPreference = "Stop"

Write-Host "📁 安装第一批：Office 办公核心（6 个）" -ForegroundColor Cyan
npx skills add https://github.com/anthropics/skills --skill docx
npx skills add https://github.com/anthropics/skills --skill pdf
npx skills add https://github.com/anthropics/skills --skill pptx
npx skills add https://github.com/anthropics/skills --skill xlsx
npx skills add https://github.com/anthropics/skills --skill doc-coauthoring
npx skills add https://github.com/anthropics/skills --skill template-skill

Write-Host "📁 安装第二批：编程效率 + 调试（7 个）" -ForegroundColor Cyan
npx skills add https://github.com/obra/superpowers --skill systematic-debugging
npx skills add https://github.com/obra/superpowers --skill test-driven-development
npx skills add https://github.com/obra/superpowers --skill planner
npx skills add https://github.com/am-will/codex-skills --skill markdown-url
npx skills add https://github.com/github/awesome-copilot --skill git-commit
npx skills add https://github.com/anthropics/skills --skill frontend-design
npx skills add https://github.com/wshobson/agents --skill typescript-advanced-types

Write-Host "📁 安装第三批：写作 + 前端 + 编排（7 个）" -ForegroundColor Cyan
npx skills add https://github.com/obra/superpowers --skill writing-skills
npx skills add https://github.com/supercent-io/skills-template --skill technical-writing
npx skills add https://github.com/wshobson/agents --skill tailwind-design-system
npx skills add https://github.com/am-will/codex-skills --skill vercel-react-best-practices
npx skills add https://github.com/anthropics/skills --skill skill-creator
npx skills add https://github.com/obra/superpowers --skill subagent-driven-development
npx skills add https://github.com/supercent-io/skills-template --skill data-analysis

Write-Host "✅ 全部技能安装完成！" -ForegroundColor Green
Write-Host "💡 重启 OpenClaw / Claude Code / CodeX 以使新技能生效" -ForegroundColor Yellow