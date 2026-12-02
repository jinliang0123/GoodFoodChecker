# GoodFoodChecker 健康飲食審查器

## 食物相剋資料庫

| 檔案 | 用途 |
|---|---|
| `data/food_interactions.json` | 原始資料（唯一要手動編輯的檔案） |
| `supabase/migrations/` | 資料表結構 |
| `supabase/seed.sql` | 由 `python3 scripts/build_seed.py` 產生的匯入資料 |
| `docs/food_interactions.md` | 由 `python3 scripts/build_report.py` 產生的內容一覽，方便審閱 |

### 結構

- `items`：食物、成分、藥物、身體狀況。`recognition_labels` 對應拍照辨識結果。
- `item_components`：食物含有哪些成分。檢查搭配時，先把食物展開成成分，再查 `interactions`。
- `interactions`：兩個 item 之間的交互作用，`item_a_id < item_b_id`。
  - `origin`：`evidence_based`（有科學根據）或 `traditional`（傳統說法）
  - `verdict`：確認／部分正確／未證實／已闢謠
  - `evidence_level`：A 官方指引或多項人體研究一致；B 有限人體證據；C 動物、體外或機轉推論；D 傳統說法
- `sources` 與 `interaction_sources`：每筆交互作用的出處。
- `condition_advice`：身體狀況對應的飲食建議。

本資料僅供衛教參考，不能取代醫師或藥師的專業建議。
