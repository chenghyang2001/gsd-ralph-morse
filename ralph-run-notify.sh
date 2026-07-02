#!/usr/bin/env bash
# morse-cli 無人值守：scaffold Ralph -> 跑到 pytest 綠 -> push -> 通知(TG+Gmail)
set +e
PROJ="$HOME/gsd-ralph-morse"
cd "$PROJ" || exit 1
export PATH="$HOME/.local/bin:$HOME/.npm-global/bin:$PATH"
unset ANTHROPIC_API_KEY   # 成本安全：強制走 Claude Max，絕不 API 計費
LOG="$PROJ/ralph-pipeline.log"
: > "$LOG"
echo "=== START $(date -u +%FT%TZ) ===" >> "$LOG"

# 1. scaffold
ralph-enable-ci >> "$LOG" 2>&1
mkdir -p .ralph/specs .ralph/logs

# 2. 大腦檔（接合縫翻譯自 GSD PLAN）
cp ~/morse-stage/ralph-PROMPT.md   .ralph/PROMPT.md
cp ~/morse-stage/ralph-fix_plan.md .ralph/fix_plan.md
cp ~/morse-stage/ralph-AGENT.md    .ralph/AGENT.md

# 3. .ralphrc：沿用前作 expense（正確 Python ALLOWED_TOOLS）+ 改名
cp ~/gsd-ralph-expense/.ralphrc .ralphrc
sed -i 's/gsd-ralph-expense/gsd-ralph-morse/g' .ralphrc

# 4. specs 給 Ralph 讀
cp .planning/phases/01-morse-encode-decode-cli/01-01-PLAN.md .ralph/specs/ 2>>"$LOG"
cp .planning/REQUIREMENTS.md .planning/PROJECT.md .planning/ROADMAP.md .ralph/specs/ 2>>"$LOG"
cp REQUIREMENTS.md .ralph/specs/ 2>>"$LOG"

# 5. dry-run
echo "=== DRY RUN ===" >> "$LOG"

# 6. 自主迴圈
echo "=== RALPH RUN $(date -u +%T)Z ===" >> "$LOG"
ralph --verbose >> "$LOG" 2>&1
RALPH_RC=$?
echo "=== RALPH EXIT rc=$RALPH_RC $(date -u +%T)Z ===" >> "$LOG"

# 7. done-gate 驗證
PYTEST_OUT=$(python3 -m pytest test_morse.py -q 2>&1)
PYTEST_RC=$?
echo "=== PYTEST rc=$PYTEST_RC ===" >> "$LOG"
echo "$PYTEST_OUT" >> "$LOG"
EXIT_REASON=$(python3 -c "import json;print(json.load(open('.ralph/status.json')).get('exit_reason',''))" 2>/dev/null)
LOOPS=$(python3 -c "import json;print(json.load(open('.ralph/status.json')).get('loop',''))" 2>/dev/null)

# 8. commit + push
git add -A >> "$LOG" 2>&1
git commit -m "feat: morse-cli via GSD->Ralph 自主執行 (run A 全 VPS)" >> "$LOG" 2>&1
PUSH_INFO=$(gh repo create chenghyang2001/gsd-ralph-morse --public --source=. --remote=origin --push 2>&1) || PUSH_INFO=$(git push -u origin HEAD 2>&1)
echo "=== PUSH: $PUSH_INFO ===" >> "$LOG"
REPO_URL="https://github.com/chenghyang2001/gsd-ralph-morse"

# 9. 狀態訊息
if [ "$PYTEST_RC" -eq 0 ]; then
  PY_SUMMARY=$(echo "$PYTEST_OUT" | tail -1)
  STATUS_ICON="OK 成功"
  BODY="[成功] morse-cli 自主執行完成（GSD→VPS→Ralph 第三次演練，全 VPS 走 A）

結果：pytest 全綠
- $PY_SUMMARY
- Ralph loops: $LOOPS / exit_reason: $EXIT_REASON / Ralph rc: $RALPH_RC
- 成本：Claude Max, \$0（ANTHROPIC_API_KEY 未設）
- Repo: $REPO_URL

流程：本機把 GSD(npm get-shit-done-cc)裝上 VPS -> headless claude -p 無互動跑 GSD 規劃(禁用問問題、自主決策) -> 接合縫翻譯成 Ralph fix_plan/PROMPT -> Ralph 自主迴圈到 pytest 綠 -> 自動 push + 本通知。

本次刻意選無狀態純演算法(摩斯電碼 encode/decode)，對照前兩次有 JSON 存檔的 todo/expense。"
else
  STATUS_ICON="FAIL 失敗"
  BODY="[失敗] morse-cli 未過 done-gate（GSD→VPS→Ralph 第三次演練，全 VPS 走 A）

pytest rc=$PYTEST_RC（未綠）
Ralph loops: $LOOPS / exit_reason: $EXIT_REASON / Ralph rc: $RALPH_RC

pytest 輸出末段：
$(echo "$PYTEST_OUT" | tail -15)

pipeline log 末段：
$(tail -25 "$LOG")

Repo(本機已 commit)：$REPO_URL"
fi
SUBJECT="[演練] morse-cli GSD到Ralph 自主執行 $STATUS_ICON"

# 10. 通知（隔離 subshell 載入憑證，避免污染 Ralph 環境）
(
  source "$HOME/.env_vars" 2>/dev/null
  source "$HOME/.claude/channels/telegram/.env" 2>/dev/null
  python3 "$HOME/scheduled-notifies/notify.py" --channels tg --message "$SUBJECT

$BODY" >> "$LOG" 2>&1
  export SUBJECT BODY
  python3 - >> "$LOG" 2>&1 <<'PY'
import os, smtplib
from email.mime.text import MIMEText
user = os.environ.get("GMAIL_USER"); pw = os.environ.get("GMAIL_APP_PASSWORD")
if not user or not pw:
    print("MAIL SKIP: missing GMAIL creds"); raise SystemExit(0)
msg = MIMEText(os.environ.get("BODY",""), "plain", "utf-8")
msg["Subject"] = os.environ.get("SUBJECT","morse-cli 自主執行")
msg["From"] = user; msg["To"] = user
try:
    s = smtplib.SMTP("smtp.gmail.com", 587, timeout=30); s.starttls(); s.login(user, pw)
    s.sendmail(user, [user], msg.as_string()); s.quit()
    print("MAIL SENT to", user)
except Exception as e:
    print("MAIL ERROR:", e)
PY
)
echo "=== DONE $(date -u +%FT%TZ) ===" >> "$LOG"
