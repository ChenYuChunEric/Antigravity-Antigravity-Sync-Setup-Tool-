---
name: git-init
description: 用 git init 初始化當前資料夾為 Git 儲存庫並建立初始提交
---

# 本機端 Git 初始化 (Local Git Setup)

當建立一個全新專案，或者要將現有資料夾加入 Git 版本控制時，請依序執行以下步驟：

## 執行步驟

1. **檢查現有狀態**：
   檢查當前資料夾是否已經是 Git 儲存庫（是否存在 `.git` 目錄）。若已是儲存庫則提示使用者，無需重複初始化。

2. **初始化儲存庫**：
   在當前工作目錄執行初始化指令：
   ```bash
   git init
   ```

3. **設定全域使用者資訊 (若尚未設定)**：
   ```bash
   git config --global user.name "EricChenYuChun"
   git config --global user.email "stu5611@gmail.com"
   ```

4. **加入暫存區與初始提交**：
   ```bash
   git add .
   git commit -m "Initial commit"
   ```

