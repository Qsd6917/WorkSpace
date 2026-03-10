# test_config.ps1
$utilsPath = Join-Path $PSScriptRoot "utils"
$configScript = Join-Path $utilsPath "config.ps1"

if (Test-Path $configScript) {
    . $configScript
    Write-Host "正在测试配置加载..." -ForegroundColor Cyan
    $config = Get-TerminalWelcomeConfig
    
    if ($config) {
        Write-Host "配置加载成功！" -ForegroundColor Green
        Write-Host "当前用户: $($config.username)"
        Write-Host "启用模块: $($config.modules -join ', ')"
    } else {
        Write-Host "配置加载失败。" -ForegroundColor Red
    }
} else {
    Write-Error "找不到配置文件脚本: $configScript"
}
