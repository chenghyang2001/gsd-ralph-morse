# morse-cli — 摩斯電碼編碼／解碼 CLI

## 目標

一個**單檔、無狀態**的命令列工具，把文字與國際摩斯電碼互轉。用來演練「GSD 規劃 → Ralph 自主執行」流水線，**刻意保持極簡**：不讀寫任何檔案、不需持久化，重點在流程不在 App 複雜度。

## 範圍（鎖死，不得擴充）

單一 Python 檔 `morse.py`，只用標準庫（`argparse` / `sys`），測試檔 `test_morse.py` 用 `pytest`。**兩個子命令**：

| 指令 | 輸入 | 輸出 |
|------|------|------|
| `encode "<text>"` | 一段文字（位置參數） | 對應摩斯電碼字串 |
| `decode "<morse>"` | 一段摩斯電碼（位置參數） | 對應文字 |

## 對照表

國際摩斯標準：`A-Z`（26 字母）、`0-9`（10 數字）。大小寫不分（一律當大寫處理）。

## 格式規則

- **encode 輸出**：同一字母的 dot/dash 相連；字母與字母間用**單一空格** ` ` 分隔；字詞（原文空白處）間用 ` / `（空格-斜線-空格）分隔。
  - 例：`encode "SOS SOS"` → `... --- ... / ... --- ...`
- **decode 輸入**：接受上述格式（空格分字母、` / ` 分字詞），輸出**大寫**文字，字詞間以單一空白分隔。
  - 例：`decode "... --- ..."` → `SOS`
- **round-trip**：`decode(encode(x))` 對僅含 A-Z0-9 與單一空白的大寫輸入應還原。

## 錯誤處理（必須）

- `encode` 遇到**無法編碼**的字元（非 A-Z、非 0-9、非空白）→ 印繁體中文錯誤訊息到 **stderr**、`exit 1`。
- `decode` 遇到**無效摩斯碼**（某個 token 不在對照表）→ 印繁體中文錯誤訊息到 **stderr**、`exit 1`。
- 空字串輸入 → 印空行、`exit 0`（不視為錯誤）。

## 邊界案例（測試須涵蓋）

1. 正常：`encode "SOS"` → `... --- ...`；`decode "... --- ..."` → `SOS`。
2. 字詞分隔：含空白的多字輸入正確用 ` / ` 分隔／還原。
3. 數字：`encode "SOS 123"` 正確涵蓋 0-9。
4. 大小寫：`encode "sos"` == `encode "SOS"`。
5. round-trip：`decode(encode("HELLO WORLD"))` == `"HELLO WORLD"`。
6. 空輸入：`encode ""` / `decode ""` → 空行、exit 0。
7. 錯誤：`encode "hi!"`（`!` 無法編碼）→ stderr + exit 1。
8. 錯誤：`decode "...---... ..--..--"`（無效 token）→ stderr + exit 1。

## 完成定義（Done）

`python3 -m pytest test_morse.py -q` **全綠**，且上述 8 個邊界案例都有對應測試。

## 目標執行環境

Linux（VPS，Python 3.12，UTF-8 locale）。**這是 done-gate 的判定環境**——不要求 Windows cp950 相容（前次 expense-cli 踩過跨平台編碼坑，這次明確把目標平台講死）。
