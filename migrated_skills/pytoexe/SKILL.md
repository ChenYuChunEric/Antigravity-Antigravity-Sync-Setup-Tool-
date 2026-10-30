---
name: pytoexe
description: 檢查 PyInstaller 環境並將指定 Python 檔案打包成獨立 .exe 執行檔
---

# Python 打包執行檔 (PyInstaller 打包流程)

當使用者需要將 Python 專案或腳本打包成 `.exe` 獨立執行檔時，請遵循以下步驟：

## 執行流程

1. **環境檢查**：
   - 檢查當前 Python 虛擬環境 (`venv`) 中是否已安裝 `pyinstaller`。
   - 若未安裝，執行：
     ```bash
     pip install pyinstaller
     ```
   - 若 pip 提示有新版本，可執行：
     ```bash
     python -m pip install --upgrade pip
     ```

2. **切換至原始碼目錄**：
   - 確保工作目錄為目標 `.py` 檔案所在的位置。

3. **執行打包指令**：
   - 找出專案的主要進入點（例如 `main.py` 或特定腳本）。
   - 取得當前版本號（從檔案內 `VERSION` 變數或使用者指定），並將版本號列入輸出檔名，格式建議為 `[檔案名稱]_v[版本號].exe`。
   - 執行打包：
     ```bash
     pyinstaller -F -n "<輸出名稱>" <主要腳本.py>
     ```

4. **錯誤處理與限制**：
   - 若打包過程中遇到報錯，嘗試排查並重試最多兩次。
   - 若嘗試兩次後仍未成功，請直接將完整錯誤訊息與可能原因回報給使用者，嚴禁無限次盲目重試。

