# Antigravity 規則與工作流同步專案

本專案旨在透過 Google Drive 雲端硬碟，實現多台電腦間 Antigravity AI 助手配置的無縫同步。透過符號連結（Symbolic Links）與目錄連接點（Junction）技術，我們可以確保 `GEMINI.md` 規則檔案、工作流、MCP 設定及技能擴充在不同裝置上保持一致。

---

## ⚡ 快速開始（自動化腳本）

如果您不想手動輸入繁瑣的指令，我們提供了一個自動化 PowerShell 腳本來幫您完成所有工作。

1. **設定執行權限**（僅需執行一次）：
   - 為了能成功執行 `.ps1` 腳本，請先以**系統管理員身份**開啟 PowerShell。
   - 輸入並執行：`Set-ExecutionPolicy -ExecutionPolicy RemoteSigned`
   - 系統詢問時輸入 `Y` 或 `A` 確認。
   > [!WARNING]
   > **安全警告與說明**：
   > - **用途**：`RemoteSigned` 策略允許執行您在本機建立的腳本（如本同步工具），但從網路下載的腳本必須經過數位簽署才能執行。
   > - **風險**：放寬執行策略會降低系統對不明腳本的防禦力。請確保您信任本專案內容再進行操作。
   > - **回復方式**：若同步完成後想恢復預設的安全層級，可執行 `Set-ExecutionPolicy Restricted`（注意：這會導致本腳本無法再次執行）。
2. **下載專案**：將本專案所有檔案下載至您的電腦。
3. **執行腳本**：
   - 右鍵點擊 `sync_setup.ps1`。
   - 選擇 **「以 PowerShell 執行」**（請確保具有管理員權限）。
4. **照著提示操作**：
   - 輸入您的 Google Drive 同步路徑。
   - 選擇 **1 (電腦 A)** 進行首次設定，或選擇 **2 (電腦 B)** 連接現有同步。

---

## 🧠 安裝為 Antigravity Skill (工作流)

如果您希望以後直接對著 Antigravity 說「幫我同步設定」就能自動執行，可以將本專案製作成一個 Skill：

1. **尋找您的工作流資料夾**：通常位於 `C:\Users\您的使用者名稱\.gemini\antigravity\global_workflows\`。
2. **複製檔案**：將本專案中的 `sync-antigravity.md` 複製到上述資料夾中。
3. **如何使用**：
   - 在 Antigravity 的對話框中輸入 `@[/sync-antigravity]` 或直接說「執行同步工作流」。
   - AI 就會自動讀取該檔案的指令，引導您完成所有設定！

---

## 📋 同步內容清單

| 項目 | 原始路徑 | 說明 |
| :--- | :--- | :--- |
| **GEMINI.md** | `%USERPROFILE%\.gemini\GEMINI.md` | AI 助手的核心規則與指令 |
| **global_workflows** | `%USERPROFILE%\.gemini\antigravity\global_workflows` | 全域自動化工作流 |
| **mcp_config.json** | `%USERPROFILE%\.gemini\antigravity\mcp_config.json` | MCP (Model Context Protocol) 伺服器配置 |
| **skills** | `%USERPROFILE%\.gemini\antigravity\skills` | 自定義技能與擴充功能 |

---

## 🚀 設定指南

### 🟢 第一階段：在「電腦 A」操作（主要來源電腦）

請在電腦 A 的**系統管理員模式**下開啟「命令提示字元 (cmd)」，執行以下操作：

1. **建立雲端同步資料夾**
   ```cmd
   mkdir "Z:\我的雲端硬碟\Antigravity_Sync"
   mkdir "Z:\我的雲端硬碟\Antigravity_Sync\skills"
   ```

2. **搬移現有檔案至雲端**
   ```cmd
   move "C:\Users\stu5611\.gemini\GEMINI.md" "Z:\我的雲端硬碟\Antigravity_Sync\GEMINI.md"
   move "C:\Users\stu5611\.gemini\antigravity\global_workflows" "Z:\我的雲端硬碟\Antigravity_Sync\global_workflows"
   move "C:\Users\stu5611\.gemini\antigravity\mcp_config.json" "Z:\我的雲端硬碟\Antigravity_Sync\mcp_config.json"
   ```

3. **建立連結（Mapping）**
   > [!TIP]
   > 為了確保 Antigravity 能夠即時偵測到檔案變動，強烈建議資料夾使用 `/J` (目錄連接點) 而非 `/D`。

   ```cmd
   :: 目錄連接點 (/J) - 推薦使用，相容性最高
   mklink /J "C:\Users\stu5611\.gemini\antigravity\skills" "Z:\我的雲端硬碟\Antigravity_Sync\skills"
   mklink /J "C:\Users\stu5611\.gemini\antigravity\global_workflows" "Z:\我的雲端硬碟\Antigravity_Sync\global_workflows"

   :: 檔案軟連結 (檔案不支援 /J)
   mklink "C:\Users\stu5611\.gemini\GEMINI.md" "Z:\我的雲端硬碟\Antigravity_Sync\GEMINI.md"
   mklink "C:\Users\stu5611\.gemini\antigravity\mcp_config.json" "Z:\我的雲端硬碟\Antigravity_Sync\mcp_config.json"
   ```

---

### 🔵 第二階段：在「電腦 B」操作（另一台電腦）

確認雲端同步完成後，在電腦 B 的**系統管理員模式**下執行：

1. **清理預設路徑（避免衝突）**
   ```cmd
   rmdir /S /Q "%USERPROFILE%\.gemini\antigravity\skills"
   rmdir /S /Q "%USERPROFILE%\.gemini\antigravity\global_workflows"
   del /Q "%USERPROFILE%\.gemini\antigravity\mcp_config.json"
   del /Q "%USERPROFILE%\.gemini\GEMINI.md"
   ```

2. **連結雲端檔案至本機**
   ```cmd
   :: 目錄連接點 (/J)
   mklink /J "%USERPROFILE%\.gemini\antigravity\skills" "G:\我的雲端硬碟\Antigravity_Sync\skills"
   mklink /J "%USERPROFILE%\.gemini\antigravity\global_workflows" "G:\我的雲端硬碟\Antigravity_Sync\global_workflows"

   :: 檔案軟連結
   mklink "%USERPROFILE%\.gemini\GEMINI.md" "G:\我的雲端硬碟\Antigravity_Sync\GEMINI.md"
   mklink "%USERPROFILE%\.gemini\antigravity\mcp_config.json" "G:\我的雲端硬碟\Antigravity_Sync\mcp_config.json"
   ```

---

## 🔍 疑難排解：如果看不到同步內容？

如果您發現雲端硬碟已有檔案，但 Antigravity 界面沒有出現，請參考以下解決方案：

### 1. 徹底重啟應用程式
Antigravity 通常只在啟動時讀取一次設定。請關閉所有相關視窗（包含 VS Code 或瀏覽器分頁）後重新開啟，強制觸發檔案掃描。

### 2. 使用 /J (目錄連接點) 代替 /D
部分應用程式的檔案監聽器（File Watcher）無法穿透軟連結（Symlink）。**目錄連接點 (Junction)** 會讓系統將其視為實體本機路徑，大幅提升即時刷新的成功率。
- **操作方式**：若您之前已建立 `/D`，請先使用 `rmdir` 刪除該捷徑（不會刪除真實檔案），再依照上述指令改用 `mklink /J` 重新建立。

---

## ⚠️ 注意事項

- **磁碟代號**：請根據您電腦上 Google Drive 的實際磁碟代號（如 `Z:` 或 `G:`）調整指令。
- **管理員權限**：執行 `mklink` 指令必須擁有系統管理員權限。
- **備份建議**：在執行搬移操作前，建議先備份重要的設定檔。

---

## 🛠️ 維護與擴充

- 未來新增的 **skills** 或修改的 **workflows** 都會自動透過雲端硬碟同步，無需再次執行指令。
- 若更換電腦，僅需執行「第二階段」的指令即可快速回復工作環境。
