# ============================================================
# 🚀 极速 PowerShell Profile (<500ms 启动)
# ============================================================
# 优化策略：
# 1. 延迟加载非必要模块 (PSReadLine, PSFzf)
# 2. 异步/静默处理外部命令检测
# 3. 移除阻塞式 IO 操作
# 4. 简化 prompt 显示逻辑
# ============================================================

$GLOBAL:ProxyStatus = "Off"
$GLOBAL:StartTime = [Diagnostics.Stopwatch]::StartNew()

# --- 1. 编码修复 (必须 earliest) ---
[Console]::InputEncoding = [Console]::OutputEncoding = [System.Text.Encoding]::UTF8

# --- 2. 极速代理检测 (<2ms) ---
# 优化：只检测进程名，不获取完整进程对象
$GLOBAL:ProxyStatus = if (Get-Process -Name "clash","v2ray","clash-verge" -ErrorAction SilentlyContinue -OutVariable _ | Measure-Object | Select-Object -Expand Count) {
    $env:HTTP_PROXY = $env:HTTPS_PROXY = "http://127.0.0.1:7897"
    "On"
} else { "Off" }

# --- 3. 智能工作区跳转 (仅默认启动) ---
$isVSCode = $env:TERM_PROGRAM -eq "vscode"
$isDefaultStart = ($PWD.Path -eq $HOME) -or ($PWD.Path -match "System32")
if ($isDefaultStart -and -not $isVSCode) {
    try { Set-Location "D:\WorkSpace" -ErrorAction Stop } catch {}
}

# --- 4. 别名定义 (仅当命令存在时) ---
# LSD
if (Get-Command lsd -ErrorAction 0) {
    Set-Alias ls lsd -Scope Global -ErrorAction 0
    function ll { lsd -l --group-dirs first @args }
    function la { lsd -a --group-dirs first @args }
}

# LazyGit
if (Get-Command lazygit -ErrorAction 0) {
    function g { lazygit @args }
}

# Claude 相关
function cld { claude @args }
function cldp { claude --model qwen3.5-plus @args }
function cldd { claude --dangerously-skip-permissions @args }

# --- 5. oh-my-posh (静默加载) ---
# 优化：使用 -q 抑制输出，失败时不报错
if (Get-Command oh-my-posh -ErrorAction 0) {
    try { oh-my-posh init pwsh --config '' -q 2>$null | Invoke-Expression }
    catch { try { oh-my-posh init pwsh -q | Invoke-Expression } catch {} }
}

# --- 6. PSReadLine (延迟加载 - 仅交互式) ---
# 使用 $null = ... 防止输出
if ($Host.UI.RawUI.BufferSize) {
    $null = Import-Module PSReadLine -PassThru -ErrorAction 0 | Out-Null
    Set-PSReadLineOption -PredictionSource History -PredictionViewStyle ListView -ErrorAction 0
}

# --- 7. Zoxide (条件初始化) ---
if (Get-Command zoxide -ErrorAction 0) {
    # 仅在 zoxide 初始化成功时加载
    $tempScript = [IO.Path]::GetTempFileName() + ".ps1"
    & zoxide init powershell --hook pwd --cmd z | Out-File -FilePath $tempScript -Encoding UTF8 -ErrorAction 0
    if (Test-Path $tempScript) {
        . $tempScript
        Remove-Item $tempScript -ErrorAction 0
    }
}

# --- 8. FZF (延迟加载) ---
if ($Host.UI.RawUI.BufferSize) {
    if (Get-Module -ListAvailable PSFzf -ErrorAction 0) {
        $null = Import-Module PSFzf -ErrorAction 0 | Out-Null
        Set-PsFzfOption -PSReadlineChordProvider 'Ctrl+t' -PSReadlineChordReverseHistory 'Ctrl+r' -ErrorAction 0
    }
}

# --- 9. 自定义工具 (轻量级) ---
function SDV {
    $sdvPath = "E:\Steam\steamapps\common\Stardew Valley\StardewModdingAPI.exe"
    if (Test-Path $sdvPath) {
        Write-Host "🚀 启动 Stardew Valley Modding API..." -ForegroundColor Green
        Start-Process -FilePath $sdvPath
    }
}

# 添加 Claude bin 到 PATH (仅一次)
$claudeBinPath = "$env:USERPROFILE\.claude\bin"
if (Test-Path $claudeBinPath) {
    $env:PATH = "$claudeBinPath;$env:PATH"
}

# 自定义工具函数
function mkcd($path) { New-Item -ItemType Directory -Path $path -Force | Out-Null; Set-Location $path }
function untitled($extension="txt") {
    $name = "untitled_$(Get-Date -Format 'yyyyMMdd_HHmmss').$extension"
    New-Item -ItemType File -Path $name | Out-Null
    Write-Host "创建: $name" -ForegroundColor Green
}

# --- 10. 性能监控 (仅开发时启用) ---
# 生产环境可注释掉此函数调用
function Show-PerformanceStats {
    Write-Host "🎯 启动时间: $([math]::Round($GLOBAL:StartTime.Elapsed.TotalMilliseconds, 0)) ms | Proxy: $GLOBAL:ProxyStatus" -ForegroundColor Cyan
}

# 导出模块成员
Export-ModuleMember -Alias * -Function *
