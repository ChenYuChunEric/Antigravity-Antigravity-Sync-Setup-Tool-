---
description: 自動化同步 Antigravity 設定至 Google Drive (支援電腦 A/B 模式)
---

您正在啟動 Antigravity 同步工作流。請協助使用者完成以下步驟：

### 1. 獲取必要資訊
- 詢問使用者其 Google Drive 的同步路徑（例如：`G:\我的雲端硬碟\Antigravity_Sync`）。
- 詢問使用者目前的操作模式：
    - **模式 A**：首次設定（將這台電腦的設定搬移至雲端）。
    - **模式 B**：同步現有（這台電腦要接收雲端上的設定）。

### 2. 執行同步指令
根據使用者的選擇與路徑，執行對應的系統指令：

#### 共通路徑變數：
- 本地 Gemini 路徑：`%USERPROFILE%\.gemini`
- 本地 Config 路徑：`%USERPROFILE%\.gemini\config`
- 本地 Antigravity 路徑：`%USERPROFILE%\.gemini\antigravity-ide`
- 檔案與資料夾路徑對應：
  - `GEMINI.md` 位於本地 Gemini 路徑 (`%USERPROFILE%\.gemini\GEMINI.md`)
  - `global_workflows` 位於本地 Config 路徑 (`%USERPROFILE%\.gemini\config\global_workflows`)
  - `mcp_config.json` 位於本地 Antigravity 路徑 (`%USERPROFILE%\.gemini\antigravity-ide\mcp_config.json`)
  - `skills` 位於本地 Antigravity 路徑 (`%USERPROFILE%\.gemini\antigravity-ide\skills`)

#### 執行邏輯：
- **模式 A**：
    1. 建立雲端資料夾。
    2. 使用 `move` 將本地檔案/資料夾搬移至雲端。
    3. 使用 `mklink /J` 連結資料夾，使用 `mklink` 連結檔案。
- **模式 B**：
    1. 使用 `rmdir /S /Q` 或 `del /Q` 刪除本地預設路徑。
    2. 從雲端路徑使用 `mklink /J` 或 `mklink` 連結回本地。

### 3. 完成與檢查
- 確認所有連結已正確建立。
- 提醒使用者**徹底重啟 Antigravity** 以確保讀取到新路徑。
