---
name: sync-antigravity
description: 自動化同步與維護 Antigravity 2.0 與 IDE 的雲端硬碟設定（支援規則、技能、MCP與專案）
---

# Antigravity 2.0 雲端同步工作流與技能

當使用者需要設定、檢查或同步 Antigravity 2.0 / Antigravity IDE 設定至 Google Drive 時，身為 AI 助手的你請引導並協助完成以下步驟：

## 1. 獲取必要環境資訊
- 詢問使用者的 Google Drive 掛載同步路徑（例如：`Z:\我的雲端硬碟\Antigravity_Sync` 或 `G:\My Drive\Antigravity_Sync`）。
- 確認使用者目前的電腦角色：
  - **模式 1 (電腦 A)**：首次設定，將本地現有規則與技能上傳至雲端共享。
  - **模式 2 (電腦 B)**：接收設定，將雲端上現有的配置連結到本機。
  - **模式 3 (遷移升級)**：將舊版 Workflows 升級為新版 Skills 並同步。

## 2. 新版路徑規範與對應表
在新版 Antigravity 2.0 中，配置結構如下：
- **核心規則**：`%USERPROFILE%\.gemini\GEMINI.md` <--> 雲端 `GEMINI.md`
- **全域技能**：`%USERPROFILE%\.gemini\config\skills` <--> 雲端 `skills/`
- **MCP 伺服器**：`%USERPROFILE%\.gemini\config\mcp_config.json` <--> 雲端 `mcp_config.json`
- **IDE 相容路徑**：
  - `%USERPROFILE%\.gemini\antigravity-ide\skills` <--> 雲端 `skills/`
  - `%USERPROFILE%\.gemini\antigravity-ide\mcp_config.json` <--> 雲端 `mcp_config.json`
- **向下相容工作流**：`%USERPROFILE%\.gemini\config\global_workflows` <--> 雲端 `global_workflows/`

## 3. 執行指引
指導使用者以管理員身分執行專案目錄下的 `sync_setup.bat` 腳本：
```cmd
# 於專案目錄以系統管理員身分執行
sync_setup.bat
```

## 4. 驗證與檢查
- 透過終端機檢查連結狀態：
  ```cmd
  dir %USERPROFILE%\.gemini\config
  ```
- 提醒使用者**徹底重啟 Antigravity 2.0 與 IDE** 以載入新技能與配置。
