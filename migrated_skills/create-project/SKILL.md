---
name: create-project
description: 在雲端硬碟 global_project 目錄下建立新專案資料夾並完成 Git 初始化
---

# 建立雲端專案 (/create-project)

當使用者呼叫此技能或需要建立全新雲端專案時，請依序執行以下步驟：

## 執行步驟

1. **確認專案名稱**：如果使用者在對話中沒有提供專案名稱，請先詢問專案名稱。
2. **建立專案資料夾**：
   - 尋找雲端硬碟中的 `global_project` 目錄（例如：`Z:\我的雲端硬碟\Antigravity_Sync\global_project\` 或使用者指定的雲端路徑）。
   - 在該目錄下建立以該專案名稱命名的新資料夾。
3. **初始化版本控制**：
   - 在剛建立的專案資料夾內執行：
     ```bash
     git init
     ```
4. **切換工作區指引**：
   - 友善提醒使用者在 Antigravity 2.0 或 IDE 中將這個新資料夾設定/開啟為 Active Workspace。

