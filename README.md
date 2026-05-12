# Antigravity 規則與工作流同步專案 (CMD 版)

本專案旨在透過 Google Drive 雲端硬碟，實現多台電腦間 Antigravity AI 助手配置的無縫同步。透過符號連結（Symbolic Links）與目錄連接點（Junction）技術，確保 `GEMINI.md` 規則檔案、工作流、MCP 設定及技能擴充在不同裝置上保持一致。

---

## ⚡ 快速開始（自動化腳本）

我們提供了一個自動化 CMD 批次檔 (`.bat`) 來幫您完成所有工作，完全免除 PowerShell 的繁瑣設定與權限限制。

1. **下載專案**：將本專案所有檔案下載至您的電腦。
2. **執行腳本**：
   - 找到 `sync_setup.bat` 檔案。
   - **右鍵點擊**該檔案，選擇 **「以系統管理員身分執行」**（務必使用管理員權限）。
3. **照著提示操作 (英文提示)**：
   - **Input Path**: 輸入您的 Google Drive 同步路徑（例如 `G:\我的雲端硬碟\Antigravity_Sync`）。
   - **Select Mode**:
     - 輸入 `1` (Computer A)：將這台電腦目前的設定搬移至雲端並建立連結。
     - 輸入 `2` (Computer B)：清除本地預設檔案，並直接連結至雲端現有的設定。

> [!IMPORTANT]
> **權限與編碼說明**：
> - 建立符號連結是系統層級操作，必須使用「系統管理員身分」執行。
> - 為確保在所有 Windows 環境下都能穩定執行，腳本採用了英文邏輯邏輯，避免中文字元編碼導致的解析錯誤。

---

## 📋 同步內容清單

| 項目 | 原始路徑 (本地) | 說明 |
| :--- | :--- | :--- |
| **GEMINI.md** | `%USERPROFILE%\.gemini\GEMINI.md` | AI 助手的核心規則與指令 |
| **global_workflows** | `%USERPROFILE%\.gemini\antigravity\global_workflows` | 全域自動化工作流 |
| **mcp_config.json** | `%USERPROFILE%\.gemini\antigravity\mcp_config.json` | MCP (Model Context Protocol) 伺服器配置 |
| **skills** | `%USERPROFILE%\.gemini\antigravity\skills` | 自定義技能與擴充功能 |

---

## 🚀 設定模式詳解

### 🟢 模式 1：電腦 A (首次設定 / 主要來源)
適用於您已經有一套設定，且希望將這套設定推送到雲端作為基準。
- 腳本會自動將本地檔案 `move` 到雲端。
- 接著在本地原位建立 `mklink` 指向雲端。

### 🔵 模式 2：電腦 B (同步現有 / 其他裝置)
適用於您在第二台電腦上，想要直接使用雲端已有的設定。
- 腳本會先刪除本地預設的空白設定（避免衝突）。
- 接著建立 `mklink` 直接指向雲端路徑。

---

## 🔍 疑難排解

### 1. 執行時出現亂碼或閃退？
目前的 `sync_setup.bat` 已優化為全英文邏輯，能極大程度避免此問題。若仍有異常，請確認您的檔案是從本專案正確下載，且未被更改過編碼。

### 2. 同步後 Antigravity 沒有反應？
Antigravity 通常在啟動時讀取設定。請關閉所有 Antigravity 相關視窗（包含 VS Code 等應用）後重新開啟，強制觸發檔案讀取。

---

## ⚠️ 注意事項

- **磁碟代號**：請根據您電腦上 Google Drive 的實際掛載代號（如 `G:`、`Z:`）調整輸入路徑。
- **備份建議**：雖然腳本會嘗試保護檔案，但在執行重大搬移操作前，仍建議手動備份您的 `.gemini` 資料夾。
