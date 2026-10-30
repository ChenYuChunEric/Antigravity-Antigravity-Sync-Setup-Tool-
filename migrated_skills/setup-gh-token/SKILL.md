---
name: setup-gh-token
description: 遵循安全性原則引導使用者安全配置或更新 GitHub Token
---

# GitHub Token 安全性處理準則與設定工具

此技能定義了在所有自動化操作中處理 GitHub Personal Access Token (PAT) 的安全性規範，並提供互動設定工具。

## 安全性最高準則

1. **禁止明碼儲存**：
   - 絕對禁止將 Token 以明碼 (Plain Text) 形式儲存在專案目錄下的 JSON、YAML、TXT 或設定檔中。
   - 專案工作目錄不應包含任何持久化的敏感憑證。

2. **優先使用 GitHub CLI (gh) 認證**：
   - 應優先透過 `gh auth login --with-token` 進行身分驗證。
   - `gh` 工具會將憑證安全地儲存在系統層級的身分驗證管理器中。

3. **輸入安全性**：
   - 嚴禁在終端機輸出 (Stdout) 中顯示完整或部分的 Token。

4. **MCP 設定更新規範**：
   - 若需要更新 MCP 伺服器的 Token，應指導使用者手動修改系統層級設定檔或透過環境變數傳遞。

5. **Token 權限原則 (Least Privilege)**：
   - 建議使用者使用 Fine-grained Personal Access Tokens，僅授予工作流所需之最小權限範圍。

## 執行輔助工具

當使用者需要檢查或設定 Token 時，可引導使用者執行專屬腳本：
[setup_token.bat](./scripts/setup_token.bat)

或由 AI 助手在終端機中啟動：
```cmd
start "" cmd.exe /k "%~dp0scripts\setup_token.bat"
```

