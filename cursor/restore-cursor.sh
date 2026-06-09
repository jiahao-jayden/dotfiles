#!/usr/bin/env bash
set -e

CURSOR_USER_DIR="$HOME/Library/Application Support/Cursor/User"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

mkdir -p "$CURSOR_USER_DIR"

echo "♻️ 恢复 Cursor 配置..."

cp "$SCRIPT_DIR/settings.json" "$CURSOR_USER_DIR/settings.json" 2>/dev/null || true
cp "$SCRIPT_DIR/keybindings.json" "$CURSOR_USER_DIR/keybindings.json" 2>/dev/null || true

if [ -d "$SCRIPT_DIR/snippets" ]; then
  rm -rf "$CURSOR_USER_DIR/snippets"
  cp -R "$SCRIPT_DIR/snippets" "$CURSOR_USER_DIR/snippets"
fi

if command -v cursor >/dev/null 2>&1 && [ -f "$SCRIPT_DIR/extensions.txt" ]; then
  cat "$SCRIPT_DIR/extensions.txt" | xargs -L 1 cursor --install-extension
else
  echo "⚠️ 找不到 cursor 命令，插件未恢复"
fi

echo "✅ Cursor 配置恢复完成"
