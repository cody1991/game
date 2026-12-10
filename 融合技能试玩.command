#!/bin/bash
cd "$(dirname "$0")" || exit 1
if command -v godot >/dev/null 2>&1; then
  exec godot --path . -- --fusion-preview
elif [ -x /opt/homebrew/bin/godot ]; then
  exec /opt/homebrew/bin/godot --path . -- --fusion-preview
elif [ -x /Applications/Godot.app/Contents/MacOS/Godot ]; then
  exec /Applications/Godot.app/Contents/MacOS/Godot --path . -- --fusion-preview
else
  echo "未找到 Godot 4。请先安装 Godot，或使用终端运行：godot --path . -- --fusion-preview"
  read -r -p '按回车退出'
fi
