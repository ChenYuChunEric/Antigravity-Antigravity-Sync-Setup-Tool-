# Antigravity 2.0 同步工具升級實施計畫 (Implement Plan)

本計畫旨在針對 Google Antigravity 2.0 與最新自訂體系（Customization System）的重大改版，全面升級跨電腦雲端同步工具。確保使用者原有的 **規則 (Rules / GEMINI.md)、工作流 (Workflows)、MCP 伺服器、技能 (Skills) 與專案 (Projects)** 能在新版環境中無縫運作。

---

## 1. 改版核心差異比對

| 項目 | 舊版架構 (Antigravity IDE 舊版) | 新版架構 (Antigravity 2.0 / 現行標準) | 升級應對策略 |
| :--- | :--- | :--- | :--- |
| **工作流程 (Workflows)** | `~/.gemini/config/global_workflows/*.md` (純 Markdown) | **已全面棄用 (Deprecated)**，改由 **Skills (`skills/<name>/SKILL.md`)** 取代 | 將舊版工作流程轉換為符合標準 YAML Frontmatter 的 Skills，自動支援 `/<name>` 斜線指令與 AI 語意調用。 |
| **全域技能 (Skills)** | `%USERPROFILE%\.gemini\antigravity-ide\skills` | **`%USERPROFILE%\.gemini\config\skills`** | 將同步目標更新為 `config\skills`，同時建立 `antigravity-ide\skills` 軟連結以雙向相容。 |
| **MCP 設定** | `%USERPROFILE%\.gemini\antigravity-ide\mcp_config.json` | **`%USERPROFILE%\.gemini\config\mcp_config.json`** | 改以 `config\mcp_config.json` 為主要同步目標，並保留 IDE 連結以確保相容。 |
| **核心規則 (Rules)** | `%USERPROFILE%\.gemini\GEMINI.md` | `%USERPROFILE%\.gemini\GEMINI.md` (維持不變) | 繼續使用符號連結同步至雲端 `GEMINI.md`。 |
| **專案管理 (Projects)** | 雲端儲存資料夾，手動切換 | `%USERPROFILE%\.gemini\config\projects` 與專案內 `.agents/` | 保持雲端專案庫，並建立專案與全域標準結構指引。 |

---

## 2. 升級步驟與工作細項

### 步驟一：工作流至技能轉換 (Workflow Migration)
將目前雲端硬碟 `Z:\我的雲端硬碟\Antigravity_Sync\global_workflows` 中的 6 個工作流：
1. `gen-readme-file.md` -> `skills/gen-readme-file/SKILL.md`
2. `git-commit-and-push.md` -> `skills/git-commit-and-push/SKILL.md`
3. `git-init.md` -> `skills/git-init/SKILL.md`
4. `create-project.md` -> `skills/create-project/SKILL.md`
5. `pytoexe.md` -> `skills/pytoexe/SKILL.md`
6. `setup-gh-token.md` -> `skills/setup-gh-token/SKILL.md`

每個技能均包含：
- 標準 YAML Frontmatter (`name`, `description`)
- 詳細的操作指令與步驟
- 保留 `setup-gh-token` 內的自動化批次腳本為輔助腳本

### 步驟二：更新批次檔腳本 (`sync_setup.bat`)
升級批次檔功能：
1. **雙環境支援**：自動適應 Antigravity 2.0 與舊版 Antigravity IDE。
2. **目錄連接點 (Junction)**：優先使用 Windows 目錄連接點（`mklink /J`）處理 `skills`、`global_workflows`，無需特殊提權即可穩定跨磁碟存取。
3. **安全備份機制**：在清理或覆蓋本地原有檔案前，先備份至 `.backup` 目錄，避免資料遺失。
4. **一鍵遷移 (Migration Mode)**：可選擇執行遷移，將本機既有的舊版 workflow 升級為 skills。

### 步驟三：更新說明文件與指南
1. 更新 `README.md`，說明新版路徑、雙向相容架構圖與使用方式。
2. 更新 `sync-antigravity.md`，讓 AI 助手能依照新版規範引導使用者同步與維護。

---

## 3. 預期交付成果
- 新版雲端技能庫結構 (`Z:\我的雲端硬碟\Antigravity_Sync\skills/`)
- 升級後的相容同步腳本 (`sync_setup.bat`)
- 升級後之說明文件 (`README.md`、`sync-antigravity.md`)
- 完整繁體中文實施報告與回覆

