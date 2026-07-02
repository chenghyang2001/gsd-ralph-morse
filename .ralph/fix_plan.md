# Ralph fix_plan — morse-cli

- [x] Task 1 (TDD RED): 建立 `test_morse.py` — 8 個 subprocess-based 測試，一案一函式，涵蓋 `.ralph/specs/01-01-PLAN.md` 的 8 個邊界案例（正常 encode/decode、字詞分隔、數字、大小寫不分、HELLO WORLD round-trip、空輸入、encode 無法編碼字元錯誤、decode 無效 token 錯誤）。用精確 stdout / stderr / exit code 斷言，Morse 字串取自 PLAN 的 `<format_contract>`。用 module-level helper 呼叫 CLI（`subprocess.run` + `sys.executable` + 相對 test 檔解析 morse.py）。只 import stdlib。此刻跑 `python3 -m pytest test_morse.py -q` 必須紅（morse.py 尚不存在）。不得建立 morse.py。
- [ ] Task 2 (轉綠): 建立 `morse.py` — 只 import `argparse`/`sys`；一個 MORSE dict（A-Z + 0-9，值見 PLAN `<format_contract>`）+ 由它導出的反查表；argparse `add_subparsers` 兩子命令 `encode`/`decode` 各取一位置參數；字母內符號相連、字母間單空格、字詞間 ` / `；encode 先轉大寫再查表、decode 輸出大寫；空字串引數印空行 exit 0；encode 遇非 A-Z/0-9/空白 → 繁中 stderr + exit 1；decode 遇未知 token → 繁中 stderr + exit 1。使 `python3 -m pytest test_morse.py -q` 全綠。不得修改 test_morse.py。
- [x] Project enabled for Ralph (ralph-enable-ci)
