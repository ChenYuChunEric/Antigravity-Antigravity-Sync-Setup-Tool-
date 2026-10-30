---
name: git-commit-and-push
description: 使用 Git CLI 與 GitHub CLI 進行標準化繁體中文提交、推送以及 Release 發布
---

# Git 版本控制提交與上傳（Token 節流模式）

【Git 與版本控制核心規則：Token 節流模式】
當你需要將程式碼備份、提交（Commit）或上傳（Push）到 GitHub 時，**絕對禁止**嘗試呼叫任何 GitHub MCP 或 API 工具。你必須嚴格使用終端機（Terminal）並透過標準的 Git CLI 指令來完成：

## 執行流程

1. **狀態檢查**：先使用 `git status` 與 `git diff` 確認修改內容。
2. **加入與提交**：
   - 使用 `git add <具體檔案>`。
   - 使用 `git commit -m "清晰簡短的繁體中文說明"`。
3. **上傳**：
   - 直接使用 `git push` 或 `git push origin <分支名稱>`。
4. **Release 發佈 (版本更新時)**：
   - 如果這次提交包含版本升級或新的打包檔（如 `.exe`），請在 Push 之後建立 Git Tag（`git tag vX.X.X` 並 `git push origin vX.X.X`）。
   - 若環境已安裝 GitHub CLI (`gh`)，請務必執行以下「自定義命名」流程：
     1. **自動偵測版本**：從程式碼中的 `VERSION` 變數或 Git Tag 取得版本號。
     2. **重新命名執行檔**：將 `dist/` 下的執行檔重新命名，格式為 `[原始檔名]_v[版本號].exe`（例如：`公文改名稱及發佈_v1.1.0.exe`），如果原始檔名為中文，則去尋找該專案的資料夾名稱，若該專案的資料夾名稱也為中文，則直接將原始檔名翻譯成英文後修改重新命名。
     3. **正式上傳**：使用指令 `gh release create vX.X.X <新路徑> -t "vX.X.X" -n "<更新說明>"`，將帶有版本號的執行檔上傳為 GitHub Release 供下載。

## 操作守則
- **禁止互動卡死**：如果終端機回傳需要輸入帳號密碼或卡住，請立即停止操作並回報給使用者，不要盲目重複嘗試。
- **精簡輸出**：執行完 Git 指令後，只要回覆「已成功 Push」，不需要把整個 Commit Log 或差異檔案重新複述一次，以節省 Token。

