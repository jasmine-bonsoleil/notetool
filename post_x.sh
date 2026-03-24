#!/bin/bash
# post_x.sh - X(Twitter)に自動投稿するスクリプト（Safari + AppleScript版）
# Usage: ./post_x.sh "投稿テキスト" [profile: teddy|akiko|goodsun]

TEXT="${1:-}"
PROFILE="${2:-teddy}"

if [ -z "$TEXT" ]; then
  echo "Usage: $0 \"投稿テキスト\" [teddy|akiko|goodsun]"
  exit 1
fi

ENCODED=$(python3 -c "import urllib.parse; print(urllib.parse.quote('''${TEXT}'''))")
URL="https://twitter.com/intent/tweet?text=${ENCODED}"

echo "[post_x.sh] プロファイル: ${PROFILE}"

# プロファイル指定でSafariウィンドウを開く
osascript << EOF
tell application "Safari"
  activate
end tell
tell application "System Events"
  tell process "Safari"
    tell menu bar 1
      tell menu bar item "ファイル"
        tell menu "ファイル"
          tell menu item "新規ウインドウ"
            tell menu 1
              click menu item "新規${PROFILE}ウインドウ"
            end tell
          end tell
        end tell
      end tell
    end tell
  end tell
end tell
EOF

sleep 2

# intent URLを開く
osascript << EOF
tell application "Safari"
  open location "${URL}"
end tell
EOF

sleep 5

echo "[post_x.sh] Cmd+Return で投稿..."
osascript << 'EOF'
tell application "System Events"
  tell process "Safari"
    keystroke return using {command down}
  end tell
end tell
EOF

sleep 2

# 投稿後ウィンドウを閉じる
osascript << 'EOF'
tell application "Safari"
  close front window
end tell
EOF

echo "[post_x.sh] ✅ 投稿完了"
exit 0
