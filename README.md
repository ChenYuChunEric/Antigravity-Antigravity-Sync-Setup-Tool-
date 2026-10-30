# 🌌 Antigravity 2.0 規則、技能與 MCP 雲端同步工具

本專案旨在透過 **Google Drive 雲端硬碟**，實現多台 Windows 電腦間 **Google Antigravity 2.0 與 Antigravity IDE** 配置的無縫同步。透過 Windows 系統的符號連結（Symbolic Links）與目錄連接點（Junction）技術，確保您的**核心規則 (Rules)、技能 (Skills)、MCP 伺服器配置、專案 (Projects) 及向下相容的工作流 (Workflows)** 在不同裝置上保持即時同步與一致。

---

## 📌 新版 Antigravity 改版重點與架構說明

在 Antigravity 2.0 與新版 Customization 自訂體系中，系統進行了以下重大升級：

1. **工作流程全面演進為「技能 (Skills)」**：
   - 舊版 `global_workflows/*.md` 純 Markdown 檔案已被官方宣告棄用。
   - 新版改為模組化的 **Skills (`skills/<name>/SKILL.md`)**，支援 YAML Frontmatter 描述，並直接原生支援斜線指令（如 `/<name>`）與 AI 語意識別自動調用。
2. **全域配置統一集中於 `.gemini\config\`**：
   - **技能目錄**：由舊版 `%USERPROFILE%\.gemini\antigravity-ide\skills` 轉移至 `%USERPROFILE%\.gemini\config\skills`。
   - **MCP 設定**：由 `%USERPROFILE%\.gemini\antigravity-ide\mcp_config.json` 轉移至 `%USERPROFILE%\.gemini\config\mcp_config.json`。
3. **雙向相容機制 (Dual Compatibility)**：
   - 本工具同時為新版全域路徑（`config\`）與舊版 IDE 路徑（`antigravity-ide\`）建立連結，確保您無論使用 **Antigravity 2.0 獨立桌面版** 或 **Antigravity IDE (VS Code 外掛/衍生版)**，皆能共用相同的技能與工具設定！
4. **雙引擎執行支援 (PowerShell + Batch)**：
   - 採用 **PowerShell 現代核心 (`sync_setup.ps1`)**：免疫換行符號問題、支援自動偵測雲端路徑、未提權時自動彈出 Windows UAC 授權。
   - 保留 **Batch 安全呼叫器 (`sync_setup.bat`)**：提供一鍵雙擊執行。

---

## 📌 同步架構示意圖

無論是在電腦 A 還是電腦 B，皆透過符號連結指向同一個雲端硬碟資料夾：

```mermaid
graph TD
    subgraph "☁️ Google Drive 雲端硬碟"
        GD_Skills["雲端 skills/ 資料夾<br>(包含 6 大標準技能)"]
        GD_Rules["雲端 GEMINI.md<br>(全域核心規範)"]
        GD_MCP["雲端 mcp_config.json<br>(MCP 伺服器設定)"]
        GD_WF["雲端 global_workflows/<br>(相容舊版工作流)"]
    end

    subgraph "💻 本地電腦 (Antigravity 2.0 & IDE)"
        Local_Rules["%USERPROFILE%\.gemini\GEMINI.md"]
        Local_Agy_Skills["%USERPROFILE%\.gemini\config\skills<br>(Antigravity 2.0 標準路徑)"]
        Local_IDE_Skills["%USERPROFILE%\.gemini\antigravity-ide\skills<br>(IDE 相容路徑)"]
        Local_Agy_MCP["%USERPROFILE%\.gemini\config\mcp_config.json<br>(標準 MCP 路徑)"]
        Local_IDE_MCP["%USERPROFILE%\.gemini\antigravity-ide\mcp_config.json<br>(IDE 相容路徑)"]
    end

    Local_Rules == 符號連結 ==> GD_Rules
    Local_Agy_Skills == Junction 連接點 ==> GD_Skills
    Local_IDE_Skills == Junction 連接點 ==> GD_Skills
    Local_Agy_MCP == 符號連結 ==> GD_MCP
    Local_IDE_MCP == 符號連結 ==> GD_MCP
```

---

## 📋 同步內容清單

本工具會自動處理以下關鍵的設定路徑：

| 項目名稱 | 新版標準路徑 (2.0) | IDE 相容路徑 | 說明 |
| :--- | :--- | :--- | :--- |
| **`GEMINI.md`** | `%USERPROFILE%\.gemini\GEMINI.md` | - | AI 助手的全域核心行為準則與安全性限制規範 |
| **`skills`** | `%USERPROFILE%\.gemini\config\skills` | `%USERPROFILE%\.gemini\antigravity-ide\skills` | 自訂技能包（取代舊版 Workflows，內含 6 大常用指令） |
| **`mcp_config.json`** | `%USERPROFILE%\.gemini\config\mcp_config.json` | `%USERPROFILE%\.gemini\antigravity-ide\mcp_config.json` | Model Context Protocol 伺服器連接配置 |
| **`global_workflows`** | `%USERPROFILE%\.gemini\config\global_workflows` | - | 舊版自動化工作流（保持向下相容） |

### 內建已遷移的 6 大標準技能：
1. **`/gen-readme-file`**：根據專案內容自動生成或翻譯為繁體中文 README 說明文件。
2. **`/git-commit-and-push`**：使用 Git CLI 與 GitHub CLI 進行標準化繁體中文提交、推送以及 Release 發布（Token 節流模式）。
3. **`/git-init`**：初始化當前資料夾為 Git 儲存庫並建立初始提交。
4. **`/create-project`**：在雲端硬碟 `global_project` 目錄下建立新專案資料夾並完成 Git 初始化。
5. **`/pytoexe`**：使用 PyInstaller 將 Python 專案打包成獨立 `.exe` 執行檔。
6. **`/setup-gh-token`**：遵循安全性原則安全配置或更新 GitHub Token（附獨立安全輔助腳本）。

---

## ⚡ 快速開始

### 步驟 1：準備環境
1. 確認您的 **Google Drive 電腦版** 已啟動並已掛載（例如掛載代號為 `Z:` 或 `G:`）。
2. 將本專案的所有檔案保持在同一個資料夾中。

### 步驟 2：執行同步腳本
您可以選擇以下任一種方式執行：

- **方式 A（推薦）**：直接雙擊或右鍵選擇「以系統管理員身分執行」[sync_setup.bat](file:///z:/%E6%88%91%E7%9A%84%E9%9B%B2%E7%AB%AF%E7%A1%AC%E7%A2%9F/Antigravity_Sync/global_project/Antigravity-Antigravity-Sync-Setup-Tool-/sync_setup.bat)。
- **方式 B（PowerShell）**：在 [sync_setup.ps1](file:///z:/%E6%88%91%E7%9A%84%E9%9B%B2%E7%AB%AF%E7%A1%AC%E7%A2%9F/Antigravity_Sync/global_project/Antigravity-Antigravity-Sync-Setup-Tool-/sync_setup.ps1) 上點擊右鍵 ➔ 選擇「使用 PowerShell 執行」。

### 步驟 3：依照提示操作
1. **確認雲端路徑**：腳本會自動偵測您的雲端硬碟路徑（例如：`Z:\我的雲端硬碟\Antigravity_Sync`），直接按 <kbd>Enter</kbd> 即可採用。
2. **選擇模式**：
   * **輸入 `1` (Computer A)**：首次設定，將本機設定移動到雲端並建立連結。
   * **輸入 `2` (Computer B)**：第二台電腦，自動備份本機預設檔後，直接連結至雲端現有設定。
   * **輸入 `3` (Migrate & Upgrade)**：一鍵將本專案內建的 6 大新版技能部署至雲端 `skills/` 目錄，並在本地建立新版路徑連接。

---

## 🔍 驗證與疑難排解

### 1. 同步完成後 Antigravity 沒有讀取到新技能或 MCP？
* Antigravity 2.0 與 Antigravity IDE 僅在**應用程式啟動時**載入設定檔與技能清單。
* 請**徹底關閉並重啟 Antigravity 2.0 桌面應用程式或 IDE 編輯器**。

### 2. 本機原有檔案會不會被洗掉？
* 在 Computer B 模式下，本腳本會主動將既有的本地檔案備份至 `%USERPROFILE%\.gemini\backup_YYYYMMDD_HHMM` 目錄下，確保資料安全無虞。

### 3. 如何確認連結是否建立成功？
在 PowerShell 中輸入以下指令即可快速檢視：
```powershell
Get-ChildItem "$HOME\.gemini\config", "$HOME\.gemini\antigravity-ide" | Where-Object { $_.LinkType } | Select-Object Name, LinkType, Target
```
若看到 `skills` 與 `global_workflows` 標示為 `Junction`，且 `mcp_config.json` 標示為 `SymbolicLink`，即代表連接完全成功！
