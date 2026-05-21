# 🌌 Antigravity 規則與工作流同步工具 (CMD 版)

本專案旨在透過 **Google Drive 雲端硬碟**，實現多台 Windows 電腦間 **Antigravity AI 助手配置** 的無縫同步。透過 Windows 系統的符號連結（Symbolic Links）與目錄連接點（Junction）技術，確保您的核心規則、工作流、MCP 設定及技能擴充在不同裝置上保持即時同步與一致。

---

## 📌 同步架構示意圖

以下是此工具的運作原理。無論是在電腦 A 還是電腦 B，皆透過符號連結指向同一個雲端資料夾：

```mermaid
graph TD
    subgraph "💻 電腦 A (首次設定 / 移至雲端)"
        A_Local[本地 .gemini 檔案] -- "Mode 1: 移至雲端並建立連結" --> A_Symlink[符號連結 / Junction]
    end

    subgraph "☁️ Google Drive 雲端硬碟"
        GD["Google Drive 同步資料夾<br>(例如 G:\我的雲端硬碟\Antigravity_Sync)"]
    end

    subgraph "💻 電腦 B (同步現有 / 接收設定)"
        B_Local[本地 .gemini 檔案] -- "Mode 2: 刪除預設並連結至雲端" --> B_Symlink[符號連結 / Junction]
    end

    A_Symlink ==> GD
    B_Symlink ==> GD
```

---

## 📋 同步內容清單

本工具會自動處理以下關鍵的設定路徑：

| 項目名稱 | 預設本地路徑 | 說明 |
| :--- | :--- | :--- |
| **`GEMINI.md`** | `%USERPROFILE%\.gemini\GEMINI.md` | AI 助手的核心系統規則與自訂指令 |
| **`global_workflows`** | `%USERPROFILE%\.gemini\config\global_workflows` | 全域自動化工作流與快捷命令 |
| **`mcp_config.json`** | `%USERPROFILE%\.gemini\antigravity-ide\mcp_config.json` | MCP (Model Context Protocol) 伺服器連接配置 |
| **`skills`** | `%USERPROFILE%\.gemini\antigravity-ide\skills` | 自定義技能與擴充功能腳本 |

---

## ⚡ 快速開始

我們提供了一個自動化 CMD 批次檔 (`sync_setup.bat`) 來協助您完成所有設定，免除手動輸入複雜指令與處理權限的繁瑣步驟。

### 步驟 1：下載並準備
1. 將本專案的所有檔案（特別是 [sync_setup.bat](file:///z:/%E6%88%91%E7%9A%84%E9%9B%B2%E7%AB%AF%E7%A1%AC%E7%A2%9F/Antigravity_Sync/global_project/Antigravity-Antigravity-Sync-Setup-Tool-/sync_setup.bat)）下載到您的電腦上。
2. 確認您的 **Google Drive 電腦版** 已啟動並已掛載（請記下您的雲端同步路徑，例如：`G:\我的雲端硬碟\Antigravity_Sync` 或 `Z:\我的雲端硬碟\Antigravity_Sync`）。

### 步驟 2：以管理員身分執行
1. 在 [sync_setup.bat](file:///z:/%E6%88%91%E7%9A%84%E9%9B%B2%E7%AB%AF%E7%A1%AC%E7%A2%9F/Antigravity_Sync/global_project/Antigravity-Antigravity-Sync-Setup-Tool-/sync_setup.bat) 檔案上點擊**右鍵**。
2. 選擇 **「以系統管理員身分執行」**（務必使用管理員權限以建立符號連結）。

### 步驟 3：依照提示輸入
根據終端機的英文提示進行操作：
1. **Input Path (輸入雲端路徑)**：輸入您的 Google Drive 同步路徑。
2. **Select Mode (選擇模式)**：
   * **輸入 `1` (Computer A)**：
     * **適用場景**：這台電腦是您的主要工作機，且已經有配置好的設定，您希望將這些設定推送到雲端作為共享基準。
     * **運作機制**：將本地設定搬移至雲端，並在本地建立連結指向雲端。
   * **輸入 `2` (Computer B)**：
     * **適用場景**：這台電腦是您的第二台或新電腦，您希望直接連結並使用雲端上已有的設定。
     * **運作機制**：清理本地預設的空白設定，並直接建立連結指向雲端。

> [!IMPORTANT]
> **權限與編碼說明**：
> * **系統權限**：建立符號連結是 Windows 系統管理員層級的操作，如果沒有使用管理員身分執行，腳本將會報錯並中斷。
> * **英文語系邏輯**：為了確保在不同語系、不同語系編碼 (CMD Code Page) 的 Windows 環境下都能穩定執行，腳本採用了全英文的顯示與輸入邏輯，避免因中文字元編碼（如 UTF-8 與 Big5 衝突）導致的解析失敗。

---

## 🔍 疑難排解

### 1. 執行時出現亂碼或閃退？
* 腳本已全面優化為英文邏輯，能大幅降低因編碼問題導致的閃退。
* 請確保您下載的是完整的 `.bat` 檔案，且沒有自行使用編輯器改變其檔案編碼。

### 2. 同步完成後 Antigravity 沒有套用新設定？
* Antigravity 通常僅在**啟動時**載入這些配置文件。
* 請**徹底重啟您的編輯器或 IDE**（例如 VS Code 等），以強制重新載入新建立的符號連結。

### 3. 如何確認連結是否建立成功？
* 您可以前往 `%USERPROFILE%\.gemini` 資料夾，檢查裡面的 `GEMINI.md` 或 `config` 資料夾是否帶有「捷徑（連結）」的小箭頭圖示。
* 也可以在命令提示字元 (CMD) 中輸入 `dir`，若成功會顯示 `<SYMLINK>` 或 `<JUNCTION>` 標記。

---

## ⚠️ 安全注意事項

* **磁碟代號確認**：請務必再次核對您 Google Drive 的掛載代號（例如 `G:`、`Z:`），路徑若輸入錯誤將無法成功建立連結。
* **手動備份建議**：雖然本腳本在搬移與覆蓋時有安全保護機制，但為了保險起見，**強烈建議在首次執行前，手動備份您的整個 `.gemini` 資料夾**。
