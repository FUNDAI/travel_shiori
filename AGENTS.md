# 開發契約（AGENTS.md）

本專案 `travel-shiori` 遵循以下工程規範：

1. **單向依賴**：`features` -> `components` / `services` / `data` -> `domain`（`domain` 零 UI 依賴）。
2. **禁止硬編碼**：嚴禁將景點名稱、經緯度、色碼硬編碼進 `src/components/` 或 `src/features/`，一律由 `trips/` JSON 與 `src/styles/tokens.css` 讀取。
3. **禁止個資與金鑰**：嚴禁在程式碼或 Git 追蹤檔中放入 API Key、PNR 訂位碼、姓名、護照號碼或其他私人個資。
4. **套件管制**：嚴禁擅自新增未經確認的 npm 套件。
5. **子路徑相容**：由於生產環境使用 GitHub Pages 子路徑 `/travel-shiori/`，未來所有 `public/` 靜態資源與 PWA 設定不得寫死 `/` 絕對路徑，須使用 `import.meta.env.BASE_URL` 或相對路徑。
6. **變更與驗證流程**：每次修改前先列出變更計畫與影響檔案；完成後必須執行 `scripts/verify.ps1` 並回報 `git status` 與 `git diff --stat`。
