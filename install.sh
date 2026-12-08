#!/usr/bin/env bash
# MPlanBar 安装脚本：下载最新 Release 的 zip，校验后安装到 /Applications。
set -euo pipefail

REPO="NCLSFU/homebrew-tap"
APP="MPlanBar.app"
DEST="/Applications"
API="https://api.github.com/repos/$REPO/releases/latest"
RAW="https://raw.githubusercontent.com/$REPO/main/Casks/mplanbar.rb"

echo "==> 查询最新版本"
VERSION="$(curl -fsSL "$API" | sed -n 's/.*"tag_name"[[:space:]]*:[[:space:]]*"v\{0,1\}\([^"]*\)".*/\1/p' | head -1)"
[ -n "$VERSION" ] || { echo "无法获取版本信息，请检查网络或仓库 $REPO 是否可访问" >&2; exit 1; }
URL="https://github.com/$REPO/releases/download/v$VERSION/MPlanBar-$VERSION.zip"
echo "    版本 $VERSION"

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

echo "==> 下载 $URL"
curl -fL --progress-bar "$URL" -o "$TMP/MPlanBar.zip"

echo "==> 校验 sha256"
EXPECTED="$(curl -fsSL "$RAW" | sed -n 's/.*sha256[[:space:]]*"\([0-9a-f]\{64\}\)".*/\1/p' | head -1)"
ACTUAL="$(shasum -a 256 "$TMP/MPlanBar.zip" | awk '{print $1}')"
if [ -n "$EXPECTED" ] && [ "$ACTUAL" != "$EXPECTED" ]; then
  echo "校验失败：期望 $EXPECTED，实际 $ACTUAL" >&2
  exit 1
fi
echo "    $ACTUAL"

if pgrep -f "$DEST/$APP/Contents/MacOS/MPlanBar" >/dev/null 2>&1; then
  echo "==> 退出正在运行的 MPlanBar"
  osascript -e 'tell application "MPlanBar" to quit' >/dev/null 2>&1 || true
  sleep 1
  pkill -f "$DEST/$APP/Contents/MacOS/MPlanBar" >/dev/null 2>&1 || true
  sleep 1
fi

echo "==> 安装到 $DEST"
ditto -x -k "$TMP/MPlanBar.zip" "$TMP"
rm -rf "$DEST/$APP"
ditto "$TMP/$APP" "$DEST/$APP"

# ad-hoc 签名、未公证，移除隔离标记
xattr -dr com.apple.quarantine "$DEST/$APP" 2>/dev/null || true

echo "==> 完成，正在启动"
open -a "$DEST/$APP"
echo "已安装 MPlanBar $VERSION"
