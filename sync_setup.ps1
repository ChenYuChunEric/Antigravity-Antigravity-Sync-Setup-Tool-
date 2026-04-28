# Antigravity 同步自動化工具 (Antigravity Sync Setup Tool)
# 版本: 1.1
# 描述: 自動化建立 Antigravity 規則與工作流的雲端同步環境。
# 
# 注意：若執行此 .ps1 檔案時出現「無法載入檔案...因為系統上已停用指令碼執行」錯誤，
# 請先以「系統管理員身份」開啟 PowerShell 並執行以下指令：
# Set-ExecutionPolicy -ExecutionPolicy RemoteSigned

$ErrorActionPreference = "Stop"

# 1. 檢查管理員權限
$currentPrincipal = New-Object Security.Principal.WindowsPrincipal([Security.Principal.WindowsIdentity]::GetCurrent())
if (-not $currentPrincipal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Write-Host "錯誤: 此腳本必須以「系統管理員身分」執行！" -ForegroundColor Red
    Write-Host "請右鍵點擊 PowerShell 並選擇「以系統管理員身分執行」。"
    Pause
    exit
}

# 2. 設置執行策略 (解決 PowerShell 權限問題)
Write-Host "`n【安全性通知】" -ForegroundColor Yellow
Write-Host "為了確保同步腳本能正確執行，需要將 PowerShell 執行策略設定為「RemoteSigned」。"
Write-Host "● 用意：允許執行您在本地建立的腳本（如本工具），並要求遠端下載的腳本必須經過簽署。"
Write-Host "● 風險：放寬限制可能增加執行到不明腳本的風險。建議僅在信任本專案內容時繼續。" -ForegroundColor Gray
$choice = Read-Host "您是否同意將系統執行策略調整為 RemoteSigned？(輸入 Y 同意 / 其他鍵跳過)"

if ($choice -eq "Y" -or $choice -eq "y") {
    Write-Host "正在設定執行策略為 RemoteSigned..." -ForegroundColor Gray
    Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope LocalMachine -Force
    Write-Host "執行策略已成功更新。" -ForegroundColor Green
}
else {
    Write-Host "已跳過執行策略設定。若後續步驟報錯，請考慮手動執行該指令。" -ForegroundColor Yellow
}

Write-Host "===============================================" -ForegroundColor Cyan
Write-Host "   Antigravity 雲端同步自動化建置工具" -ForegroundColor Cyan
Write-Host "===============================================" -ForegroundColor Cyan

# 3. 定義路徑
$localGeminiDir = "$env:USERPROFILE\.gemini"
$localAntigravityDir = "$localGeminiDir\antigravity"

$targets = @(
    @{ Name = "GEMINI.md"; Path = "$localGeminiDir\GEMINI.md"; Type = "File" },
    @{ Name = "global_workflows"; Path = "$localAntigravityDir\global_workflows"; Type = "Dir" },
    @{ Name = "mcp_config.json"; Path = "$localAntigravityDir\mcp_config.json"; Type = "File" },
    @{ Name = "skills"; Path = "$localAntigravityDir\skills"; Type = "Dir" }
)

# 4. 獲取雲端硬碟路徑
$drivePath = Read-Host "請輸入您的 Google Drive 同步資料夾路徑 (例如 G:\我的雲端硬碟\Antigravity_Sync)"
if (-not $drivePath.EndsWith("\")) { $drivePath += "\" }

if (-not (Test-Path $drivePath)) {
    Write-Host "雲端路徑不存在，正在建立..." -ForegroundColor Yellow
    New-Item -ItemType Directory -Path $drivePath -Force | Out-Null
}

# 5. 選擇模式
Write-Host "`n請選擇模式："
Write-Host "1. 電腦 A (首次設定)：搬移現有設定至雲端並建立連結"
Write-Host "2. 電腦 B (同步現有)：刪除本地預設檔案並連接至雲端"
$mode = Read-Host "請輸入數字 (1 或 2)"

if ($mode -eq "1") {
    Write-Host "`n--- 開始執行電腦 A 設定 ---" -ForegroundColor Green
    foreach ($item in $targets) {
        $src = $item.Path
        $dest = Join-Path $drivePath $item.Name
        
        if (Test-Path $src) {
            Write-Host "正在搬移 $($item.Name) 到雲端..."
            if (Test-Path $dest) {
                Write-Host "警告: 雲端已存在 $($item.Name)，將跳過搬移。" -ForegroundColor Yellow
            }
            else {
                Move-Item -Path $src -Destination $dest -Force
            }
            
            # 建立連結
            if ($item.Type -eq "Dir") {
                cmd /c "mklink /J ""$src"" ""$dest"""
            }
            else {
                cmd /c "mklink ""$src"" ""$dest"""
            }
        }
        else {
            if ($item.Name -eq "skills") {
                # 如果 skills 不存在就直接在雲端建一個
                if (-not (Test-Path $dest)) { New-Item -ItemType Directory -Path $dest | Out-Null }
                cmd /c "mklink /J ""$src"" ""$dest"""
            }
            else {
                Write-Host "找不到 $($item.Name)，跳過。" -ForegroundColor Gray
            }
        }
    }
}
elseif ($mode -eq "2") {
    Write-Host "`n--- 開始執行電腦 B 設定 ---" -ForegroundColor Green
    foreach ($item in $targets) {
        $src = $item.Path
        $dest = Join-Path $drivePath $item.Name
        
        if (-not (Test-Path $dest)) {
            Write-Host "錯誤: 雲端找不到 $($item.Name)，請確認電腦 A 是否已完成同步。" -ForegroundColor Red
            continue
        }

        # 清理本地
        if (Test-Path $src) {
            Write-Host "正在清理本地舊有的 $($item.Name)..."
            Remove-Item -Path $src -Recurse -Force
        }

        # 建立連結
        Write-Host "正在建立 $($item.Name) 的連結..."
        if ($item.Type -eq "Dir") {
            cmd /c "mklink /J ""$src"" ""$dest"""
        }
        else {
            cmd /c "mklink ""$src"" ""$dest"""
        }
    }
}
else {
    Write-Host "無效的選擇，結束程式。" -ForegroundColor Red
    exit
}

Write-Host "`n===============================================" -ForegroundColor Cyan
Write-Host "   設定完成！請重啟 Antigravity 以套用變更。" -ForegroundColor Green
Write-Host "===============================================" -ForegroundColor Cyan
Pause
