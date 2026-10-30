# Antigravity 同步工具改版升級任務清單

- [x] **階段一：分析與規劃**
  - [x] 解析 Antigravity 2.0 / 新版 Customization 體系變更
  - [x] 比對舊版（Workflows / IDE 路徑）與新版（Skills / Config 路徑）差異
  - [x] 擬定實施計畫文件 (`implement_plan.md`)

- [x] **階段二：工作流（Workflows）遷移為技能（Skills）**
  - [x] 針對雲端硬碟上的 6 個舊版工作流進行格式升級
  - [x] 建立標準 `skills/<name>/SKILL.md` 結構於 `migrated_skills/`
  - [x] 支援 `/<name>` 斜線指令與語意識別

- [x] **階段三：升級同步批次腳本 (`sync_setup.bat` & `sync_setup.ps1`)**
  - [x] 提供 PowerShell 核心執行腳本 (`sync_setup.ps1`)，具備自動請求管理員提權、自動偵測雲端路徑功能
  - [x] 批次檔 (`sync_setup.bat`) 採單行安全呼叫架構，徹底根除 Windows CMD 換行偏移 BUG
  - [x] 加入 `.editorconfig` 與 `.gitattributes`，防止編輯器自動存成 LF 換行
  - [x] 支援新版全域路徑 (`~/.gemini/config/skills`、`~/.gemini/config/mcp_config.json`)
  - [x] 保持舊版相容路徑 (`~/.gemini/antigravity-ide/`)
  - [x] 增強安全性（自動備份、預防覆蓋、容錯機制）
  - [x] 新增模式 3：自動升級遷移（將遷移後的 Skills 一鍵部屬至雲端並建立連結）

- [x] **階段四：更新專案文件與指引**
  - [x] 更新 `README.md` 架構圖與說明
  - [x] 更新 `sync-antigravity.md` 工作流程
  - [x] 總結升級指南與使用者回報
